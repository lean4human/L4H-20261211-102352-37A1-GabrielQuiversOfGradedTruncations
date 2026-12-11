import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (k : Type) [Field k] [IsAlgClosed k]
    (A B : Type) [Ring A] [Ring B] [Algebra k A] [Algebra k B]
    (gA : ℤ → Submodule k A) (gB : ℤ → Submodule k B)
    [GradedAlgebra gA] [GradedAlgebra gB],
    (∀ i < 0, gA i = ⊥) →
    (∀ i < 0, gB i = ⊥) →
    Algebra.adjoin k ((gA 0 : Set A) ∪ (gA 1 : Set A)) = ⊤ →
    Algebra.adjoin k ((gB 0 : Set B) ∪ (gB 1 : Set B)) = ⊤ →
    (∀ i, Module.Finite k (gA i)) →
    (∀ i, Module.Finite k (gB i)) →
    Nonempty (A ≃ₐ[k] B) →
    let primitive (R : Type) [Ring R] (e : R) : Prop :=
      e ≠ 0 ∧ e * e = e ∧
        ∀ p q : R, p * p = p → q * q = q → p * q = 0 → q * p = 0 →
          e = p + q → p = 0 ∨ q = 0
    let equivalent (R : Type) [Ring R] (e f : R) : Prop :=
      ∃ x y : R, x = e * x * f ∧ y = f * y * e ∧ x * y = e ∧ y * x = f
    let representatives (R : Type) [Ring R] (n : ℕ) (e : Fin n → R) : Prop :=
      (∀ i, primitive R (e i)) ∧
        ∀ f : R, primitive R f → ∃! i : Fin n, equivalent R f (e i)
    let radical (R : Type) [Ring R] : Ideal R :=
      sInf {L : Ideal R | IsCoatom L}
    let arrowCount (R : Type) [Ring R] [Algebra k R] (source target : R) : ℕ :=
      Module.finrank k (Submodule.span k
        {x : R | ∃ r : R, r ∈ radical R ∧ x = target * r * source}) -
      Module.finrank k (Submodule.span k
        {x : R | ∃ r s : R, r ∈ radical R ∧ s ∈ radical R ∧
          x = target * (r * s) * source})
    ∀ (C D : Type) [Ring C] [Ring D] [Algebra k C] [Algebra k D]
      (qA : A →ₐ[k] C) (qB : B →ₐ[k] D),
      Function.Surjective qA →
      Function.Surjective qB →
      LinearMap.ker qA.toLinearMap = (⨆ i : {i : ℤ // 2 ≤ i}, gA i.val) →
      LinearMap.ker qB.toLinearMap = (⨆ i : {i : ℤ // 2 ≤ i}, gB i.val) →
      ∃ (m n : ℕ) (e : Fin m → C) (f : Fin n → D) (σ : Fin m ≃ Fin n),
        representatives C m e ∧ representatives D n f ∧
          ∀ i j : Fin m, arrowCount C (e i) (e j) = arrowCount D (f (σ i)) (f (σ j))
