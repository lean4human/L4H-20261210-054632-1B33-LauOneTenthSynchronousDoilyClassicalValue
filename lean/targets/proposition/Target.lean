import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.ZMod.Basic
import Mathlib.InformationTheory.Hamming
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

open Finset

-- The variable triples of Table 3, in order from E0 to E14.
def LauDoily.vars : (Fin 15) → Fin 3 → Fin 15 := ![
  ![0,3,6], ![1,3,7], ![2,3,8], ![0,4,9], ![1,4,10],
  ![2,4,11], ![0,5,12], ![1,5,13], ![2,5,14], ![6,11,13],
  ![10,12,8], ![14,7,9], ![6,10,14], ![11,12,7], ![13,8,9]]

def LauDoily.odd (e : (Fin 15)) : Bool := decide (12 ≤ e.val)

def LauDoily.sat (e : (Fin 15)) (a : (Fin 3 → Bool)) : Prop := (∑ i, (a i).toNat) % 2 = (LauDoily.odd e).toNat

private instance LauDoily.decidableSat (e : (Fin 15)) (a : (Fin 3 → Bool)) : Decidable (LauDoily.sat e a) := inferInstanceAs (Decidable (_ = _))

def LauDoily.meet (e f : (Fin 15)) : Prop := e ≠ f ∧
  ((univ.image (LauDoily.vars e)) ∩ (univ.image (LauDoily.vars f))).card = 1

private instance LauDoily.decidableMeet (e f : (Fin 15)) : Decidable (LauDoily.meet e f) := inferInstanceAs (Decidable (_ ∧ _))

def LauDoily.R (e f : (Fin 15)) (a b : (Fin 3 → Bool)) : Prop :=
  LauDoily.sat e a ∧ LauDoily.sat f b ∧ ∀ i j, LauDoily.vars e i = LauDoily.vars f j → a i = b j

private instance LauDoily.decidableR (e f : (Fin 15)) (a b : (Fin 3 → Bool)) : Decidable (LauDoily.R e f a b) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

private def LauDoily.intersecting : Finset ((Fin 15) × (Fin 15)) := univ.filter fun q => LauDoily.meet q.1 q.2

-- The two terms average wins over ordered intersecting pairs and diagonal pairs.
noncomputable def LauDoily.winProb (p : ℝ) (A B : (Fin 15 → Fin 3 → Bool)) : ℝ :=
  (1-p) * (((LauDoily.intersecting.filter fun q => LauDoily.R q.1 q.2 (A q.1) (B q.2)).card : ℝ) /
    LauDoily.intersecting.card) + p * (((univ.filter fun e => LauDoily.R e e (A e) (B e)).card : ℝ) / 15)

noncomputable def LauDoily.classicalValue (p : ℝ) : ℝ :=
  letI := Fintype.ofFinite ((Fin 15 → Fin 3 → Bool) × (Fin 15 → Fin 3 → Bool))
  (univ : Finset ((Fin 15 → Fin 3 → Bool) × (Fin 15 → Fin 3 → Bool))).sup' univ_nonempty (fun S => LauDoily.winProb p S.1 S.2)

def wishpool_target_prop : Prop := LauDoily.classicalValue (1/10) = 22/25
