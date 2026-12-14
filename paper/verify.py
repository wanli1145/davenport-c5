"""Replay the rank-three computation and the supplementary checks offline."""
import argparse
import hashlib
from pathlib import Path
import subprocess
import sys

DATA_SHA256 = 'ddb9a9a89aaed327f676162aa39733154414547defa5134350340f76afa67fa2'
HERE = Path(__file__).resolve().parent


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--data', type=Path, default=HERE.parent / 'davenport',
                        help='directory of the v1.0.0 data and programs')
    parser.add_argument('--full', action='store_true',
                        help='also regenerate all lists and check the character certificates')
    parser.add_argument('--lean', metavar='LEAN', help='also run the auxiliary Lean files')
    parser.add_argument('--examples-only', action='store_true',
                        help='run only the five supplementary tests, without v1 data')
    args = parser.parse_args()
    if args.examples_only and (args.full or args.lean):
        parser.error('use --examples-only on its own')
    if sys.version_info < (3, 10):
        parser.error('Python 3.10 or later is required')
    for name in ('norm', 'layers', 'odd_moduli', 'fibres', 'cyclic'):
        print('Checking', name, flush=True)
        subprocess.run([sys.executable, '-IB', str(HERE / 'checks' / (name + '.py'))],
                       check=True)
    if args.examples_only:
        print('Examples passed. No exhaustive verification was requested.')
        return
    root = args.data.resolve()
    manifest = root / 'SHA256SUMS'
    if not manifest.is_file() or digest(manifest) != DATA_SHA256:
        parser.error('missing or changed v1.0.0 manifest. Check --data')
    records = manifest.read_text(encoding='utf-8').splitlines()
    for row in records:
        expected, name = row.split('  ', 1)
        if digest(root / name) != expected:
            parser.error('changed v1.0.0 file ' + name)
    if args.lean:
        listed = {name for _, name in (row.split('  ', 1) for row in records)
                  if name.startswith('formal/') and name.endswith('.lean')}
        if listed != {path.relative_to(root).as_posix() for path in (root/'formal').glob('*.lean')}:
            parser.error('the auxiliary Lean file list differs from v1.0.0')
    cmd = [sys.executable, '-IB', 'replay.py']
    if args.full:
        cmd.extend(['--regenerate', '--alternate'])
    if args.lean:
        cmd.extend(['--lean', args.lean])
    subprocess.run(cmd, cwd=root, check=True)


if __name__ == '__main__':
    main()
