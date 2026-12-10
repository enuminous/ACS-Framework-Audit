import Lean
open Lean.Grind

namespace ACSPaperA
variable {R : Type u} [CommRing R]

def fsum : {n : Nat} → (Fin n → R) → R
  | 0, _ => 0
  | n + 1, f => fsum (fun i : Fin n => f i.succ) + f 0

theorem fsum_sub {n : Nat} (f g : Fin n → R) :
    fsum (fun i => f i - g i) = fsum f - fsum g := by
  induction n with
  | zero => simp only [fsum]; grind
  | succ n ih =>
    simp only [fsum, ih]
    grind

theorem fsum_add {n : Nat} (f g : Fin n → R) :
    fsum (fun i => f i + g i) = fsum f + fsum g := by
  induction n with
  | zero => simp only [fsum]; grind
  | succ n ih =>
    simp only [fsum, ih]
    grind

theorem fsum_zero (n : Nat) : (fsum (fun _ : Fin n => (0 : R))) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [fsum, ih]; grind

theorem fsum_swap {m n : Nat} (f : Fin m → Fin n → R) :
    fsum (fun i => fsum (fun j => f i j)) = fsum (fun j => fsum (fun i => f i j)) := by
  induction m with
  | zero => simp only [fsum, fsum_zero]
  | succ m ih =>
    simp only [fsum.eq_2, fsum_add, ih]

abbrev Mat (n : Nat) (R : Type u) := Fin n → Fin n → R

def mul {n : Nat} (A B : Mat n R) : Mat n R :=
  fun i j => fsum (fun k => A i k * B k j)

def commutator {n : Nat} (A B : Mat n R) : Mat n R :=
  fun i j => mul A B i j - mul B A i j

def trace {n : Nat} (A : Mat n R) : R := fsum (fun i => A i i)

theorem trace_commutator {n : Nat} (A B : Mat n R) :
    trace (commutator A B) = 0 := by
  unfold trace commutator mul
  rw [fsum_sub, fsum_swap (fun i k => A i k * B k i)]
  have h : (fun k i => A i k * B k i) = (fun k i => B k i * A i k) := by
    funext k i
    grind
  change fsum (fun k => fsum ((fun k i => A i k * B k i) k)) -
    fsum (fun k => fsum ((fun k i => B k i * A i k) k)) = 0
  rw [h]
  grind

theorem fsum_star (star : R → R) (star_zero : star 0 = 0)
    (star_add : ∀ x y, star (x + y) = star x + star y)
    {n : Nat} (f : Fin n → R) :
    star (fsum f) = fsum (fun i => star (f i)) := by
  induction n with
  | zero => simpa only [fsum] using star_zero
  | succ n ih => simp only [fsum, star_add, ih]

theorem skewHermitian_commutator (star : R → R)
    (star_zero : star 0 = 0)
    (star_add : ∀ x y, star (x + y) = star x + star y)
    (star_sub : ∀ x y, star (x - y) = star x - star y)
    (star_mul : ∀ x y, star (x * y) = star y * star x)
    {n : Nat} (A B : Mat n R)
    (hA : ∀ i j, star (A j i) = - A i j)
    (hB : ∀ i j, star (B j i) = - B i j) :
    ∀ i j, star (commutator A B j i) = - commutator A B i j := by
  intro i j
  simp only [commutator, mul, star_sub, fsum_star star star_zero star_add, star_mul,
    hA, hB]
  have h₁ : (fun k => -B i k * -A k j) = (fun k => B i k * A k j) := by
    funext k
    grind
  have h₂ : (fun k => -A i k * -B k j) = (fun k => A i k * B k j) := by
    funext k
    grind
  rw [h₁, h₂]
  grind

#print axioms trace_commutator
#print axioms skewHermitian_commutator
end ACSPaperA
