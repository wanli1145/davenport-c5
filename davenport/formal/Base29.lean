import Init

/-!
Closed, kernel-reduced checks of the three completed sequences of length 29.
The certificate entries are decimal bit masks, with position 0 at the low bit.
The three rows below are transcribed in order from the following two files.
  davenport/enumeration/S29.txt
  SHA256 53b795e70420d831708cc0615a7b80cd01282a30b40edc039ce7c69233231772
  davenport/linear/S29.cert
  SHA256 e460f3bbf0997fa5b172f3e9994e6acbf43ba37e43953d6402d470cebb0398db
Run from the project root to compare the data with no external dependencies.
python3 - <<'PYTHON'
from pathlib import Path
import re
lean = Path("davenport/formal/Base29.lean").read_text()
for tag, path in [("seq","enumeration/S29.txt"), ("cert","linear/S29.cert")]:
    rows = re.findall(r"def "+tag+r"[123] : List Nat := \[(.+)\]", lean)
    data = (Path("davenport") / path).read_text().splitlines()
    assert [" ".join(r.split(",")) for r in rows] == data
PYTHON

This verifies the displayed cases. Exhaustiveness of the classification is separate.
-/
namespace Davenport.Base29

def seq1 : List Nat := [1,1,1,1,5,5,5,5,6,6,6,6,25,25,25,25,26,26,26,26,32,32,32,37,37,37,57,57,57]
def seq2 : List Nat := [1,1,1,1,5,5,5,5,6,6,6,6,25,25,25,25,27,27,27,27,34,34,34,34,44,44,44,44,107]
def seq3 : List Nat := [1,1,1,1,5,5,5,5,6,6,6,6,25,25,25,25,32,32,32,38,38,38,38,49,49,49,69,69,69]

def cert1 : List Nat := [1015816,3972,472920064,201343089,63963184,25194562,308281347]
def cert2 : List Nat := [147357704,421892,120586480,118554627,270534401,268503152,3970]
def cert3 : List Nat := [4685832,3972,478687233,70778899,134246498,319815728,60833856]

def selected (m i : Nat) : Bool := (m >>> i) % 2 == 1

def size (m : Nat) : Nat := (List.range 29).countP (selected m)

/-- A base-five digit at place d (one of 1, 5, 25), summed over the selected positions. -/
def coord (s : List Nat) (m d : Nat) : Nat :=
  (s.zipIdx.map (fun p => if selected m p.2 then (p.1 / d) % 5 else 0)).sum % 5

def zeroSum (s : List Nat) (m : Nat) : Bool :=
  coord s m 1 == 0 && coord s m 5 == 0 && coord s m 25 == 0

def properBlock (s : List Nat) (m : Nat) : Bool :=
  0 < m && m < 2^29 - 1 && zeroSum s m

/-- The first two blocks are disjoint 6-sets. The five other blocks
    are proper in the residual 17-set and cover each residual position twice. -/
def valid (s cert : List Nat) : Bool :=
  let a := cert.headD 0
  let b := cert.tail.headD 0
  let rest := cert.tail.tail
  cert.length == 7 &&
    s.length == 29 && s.all (fun x => 0 < x && x < 125) &&
    zeroSum s (2^29 - 1) && cert.all (properBlock s) &&
    size a == 6 && size b == 6 &&
    rest.length == 5 &&
    rest.all (fun m => size m < 17) &&
    (List.range 29).all (fun i =>
      !(selected a i && selected b i) &&
      rest.countP (fun m => selected m i) == (if selected a i || selected b i then 0 else 2))

theorem valid1 : valid seq1 cert1 = true := by decide +kernel
theorem valid2 : valid seq2 cert2 = true := by decide +kernel
theorem valid3 : valid seq3 cert3 = true := by decide +kernel

#print axioms valid1
#print axioms valid2
#print axioms valid3

end Davenport.Base29
