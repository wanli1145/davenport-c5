#!/usr/bin/env python3
"""Offline reproducibility driver. Python 3.10+ and C++17 with unsigned __int128.
No network or external Python packages. Default: full verification of the main route.
"""
from pathlib import Path
import argparse
import hashlib
import os
import subprocess as sp
import sys
import tempfile

base = Path(__file__).resolve().parent
p = argparse.ArgumentParser(description=__doc__)
p.add_argument('--regenerate', action='store_true', help='independently regenerate all three input lists')
p.add_argument('--alternate', action='store_true', help='also verify the Fourier certificates')
p.add_argument('--lean', metavar='LEAN', help='also check auxiliary lemmas with the named Lean executable')
options = p.parse_args()

def run(*args, **kwargs):
    print('+', *(str(a) for a in args), flush=True)
    sp.run(args, cwd=base, check=True, **kwargs)

def compile_cpp(src, out):
    run(os.environ.get('CXX','c++'),'-std=c++17','-O3','-Wall','-Wextra',src,'-o',out)

def verify_files():
    manifest=base/'SHA256SUMS'
    if not manifest.is_file():
        return
    entries=manifest.read_text().splitlines()
    for line in entries:
        digest, name=line.split('  ',1)
        if hashlib.sha256((base/name).read_bytes()).hexdigest()!=digest:
            raise ValueError('file differs from manifest: '+name)
    print('SHA256 manifest matched:',len(entries),'files',flush=True)

verify_files()
with tempfile.TemporaryDirectory(prefix='davenport-') as tmp:
    tmp=Path(tmp)
    compile_cpp('cover/check.cpp',tmp/'check')
    run(tmp/'check','33')
    if options.regenerate:
        compile_cpp('enumeration/scan.cpp',tmp/'scan')
    for n in (29,24,19):
        name=f'S{n}.txt'
        given=Path('enumeration')/name
        if options.regenerate:
            with (tmp/name).open('wb') as f:
                run(tmp/'scan',str(n),stdout=f)
            if (tmp/name).read_bytes()!=(base/given).read_bytes():
                raise ValueError('regenerated data differ: '+name)
            print('byte-exact regeneration:',name,flush=True)
        run(tmp/'check',str(n),given)
    run(sys.executable,'-B','linear/verify.py','--full')
    if options.alternate:
        run(sys.executable,'-B','structural/check.py')
    if options.lean:
        for path in sorted((base/'formal').glob('*.lean')):
            run(options.lean,'-j1',path.relative_to(base))
print('PASS: finite coverage and all integer moment certificates. This is not a Lean proof of the main theorem.')
