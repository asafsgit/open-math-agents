import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 16000000

namespace MorleyZeroWeight

def coeff : Array (Array Int) := #[
  #[19683, -52488, -43740, 122472, 59778, -40824, -4860, 1944, 243],
  #[-52488, 116640, 318816, -85536, -356400, 28512, 35424, -4320, -648],
  #[-43740, 318816, -452304, -923616, 127512, 307872, -50256, -11808, -540],
  #[122472, -85536, -923616, 188064, 859248, -62688, -102624, 3168, 1512],
  #[59778, -356400, 127512, 859248, -13524, -286416, 14168, 13200, 738],
  #[-40824, 28512, 307872, -62688, -286416, 20896, 34208, -1056, -504],
  #[-4860, 35424, -50256, -102624, 14168, 34208, -5584, -1312, -60],
  #[1944, -4320, -11808, 3168, 13200, -1056, -1312, 160, 24],
  #[243, -648, -540, 1512, 738, -504, -60, 24, 3],
]

def choose (n k : Nat) : Nat :=
  ((List.range k).foldl (fun prod j => prod * (n-j)) 1) /
    ((List.range k).foldl (fun prod j => prod * (j+1)) 1)

def factorial (n : Nat) : Nat :=
  (List.range n).foldl (fun p j => p*(j+1)) 1

def fcoef (strip : Bool) (i j : Nat) : Int :=
  if strip then coeff[i+1]![j]! else coeff[i]![j]!

def scaled (strip : Bool) (lower upper i j : Nat) : Int :=
  let nx := if strip then 7 else 8
  ((List.range 9).drop j).foldl
    (fun sum b => sum + fcoef strip i b * (choose b j : Int) *
      ((lower^(b-j) * 16^(8-b)) : Int)) 0 *
      (((3^(nx-i) * (upper-lower)^j) : Nat) : Int)

def scaledTable (strip : Bool) (lower upper : Nat) : Array (Array Int) :=
  (List.range (if strip then 8 else 9)).toArray.map (fun i =>
    (List.range 9).toArray.map (fun j => scaled strip lower upper i j))

def bernstein (nx : Nat) (table : Array (Array Int)) (k l : Nat) : Int :=
  (List.range (k+1)).foldl (fun sum i =>
    sum + ((List.range (l+1)).foldl (fun inner j =>
      inner + table[i]![j]! * (((choose l j * factorial (8-j) * factorial j) : Nat) : Int)) 0) *
        (((choose k i * factorial (nx-i) * factorial i) : Nat) : Int)) 0

def certificate (strip : Bool) (lower upper boundNum boundDen : Nat) : Bool :=
  let nx := if strip then 7 else 8
  let table := scaledTable strip lower upper
  let d := 16^8 * 3^nx * factorial nx * factorial 8
  (List.range (nx+1)).all fun k =>
    (List.range 9).all fun l => decide (((boundNum*d : Nat) : Int) ≤ (boundDen : Int) * bernstein nx table k l)

theorem bottomBernstein : certificate false 0 5 65536 27 = true := by decide +kernel

theorem upperBernstein :
    certificate true 5 8 18604321830048175 3131031158784 = true := by decide +kernel

#print axioms bottomBernstein
#print axioms upperBernstein
end MorleyZeroWeight
