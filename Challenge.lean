module

public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.Functoriality
public import Mathlib.RepresentationTheory.Homological.GroupHomology.Functoriality

@[expose] public section

namespace Mathoverflow238770

def IsIntegralHomologyEquiv {G K : Type} [Group G] [Group K] (f : G →* K) : Prop :=
  ∀ n : ℕ, CategoryTheory.IsIso (groupHomology.map (A := Rep.trivial ℤ G ℤ)
    (B := Rep.trivial ℤ K ℤ) f (CategoryTheory.CategoryStruct.id _) n)

def IsIntegralCohomologyEquiv {G K : Type} [Group G] [Group K] (f : G →* K) : Prop :=
  ∀ n : ℕ, CategoryTheory.IsIso (groupCohomology.map (A := Rep.trivial ℤ K ℤ)
    (B := Rep.trivial ℤ G ℤ) f (CategoryTheory.CategoryStruct.id _) n)

def IsPerfectGroup (G : Type) [Group G] : Prop :=
  commutator G = ⊤

theorem isIntegralCohomologyEquiv_of_isIntegralHomologyEquiv
    {G K : Type} [Group G] [Group K] {f : G →* K} (hf : IsIntegralHomologyEquiv f) :
    IsIntegralCohomologyEquiv f := by
  sorry

theorem exists_countable_perfect_acyclic_overgroup (S : Type) [Group S] [Countable S] :
    ∃ (B : Type) (_ : Group B),
      Countable B ∧ Infinite B ∧
      (∀ b : B, ∃ x y : B, x * y * x⁻¹ * y⁻¹ = b) ∧
      IsPerfectGroup B ∧
      (∀ n : ℕ, Subsingleton (groupHomology (Rep.trivial ℤ B ℤ) (n + 1))) ∧
      ∃ (j : S →* B), Function.Injective j := by
  sorry

theorem coprime_split_amalgamation_homology_equiv
    (N S Q : Type) [Group N] [Group S] [Group Q] [Finite N] [Finite S] [Finite Q]
    (ρ : S →* MulAut N)
    (hNS : Nat.Coprime (Nat.card N) (Nat.card S))
    (hNQ : Nat.Coprime (Nat.card N) (Nat.card Q)) :
    ∃ (K : Type) (_ : Group K),
      Countable K ∧ Infinite K ∧
      ((IsPerfectGroup Q ∧
          Subgroup.closure {x : N | ∃ (y : N) (s : S), y⁻¹ * ρ s y = x} = ⊤) →
        IsPerfectGroup K) ∧
      ∀ (π : Q →* S), Function.Surjective π →
        ∃ (f : N ⋊[ρ.comp π] Q →* K),
          Function.Injective f ∧ IsIntegralHomologyEquiv f ∧ IsIntegralCohomologyEquiv f := by
  sorry

theorem order_twenty_four_witness_and_homology :
    ∃ (K G H : Type) (_ : Group K) (_ : Group G) (_ : Group H),
      Countable K ∧ Infinite K ∧ Finite G ∧ Finite H ∧
      Nat.card G = 24 ∧ Nat.card H = 24 ∧
      Nonempty (Subgroup.center G ≃* Multiplicative (ZMod 2) × Multiplicative (ZMod 2)) ∧
      Nonempty (Subgroup.center H ≃* Multiplicative (ZMod 4)) ∧
      ¬ Nonempty (G ≃* H) ∧
      (∃ (f : G →* K) (g : H →* K),
        Function.Injective f ∧ Function.Injective g ∧
        IsIntegralHomologyEquiv f ∧ IsIntegralHomologyEquiv g ∧
        IsIntegralCohomologyEquiv f ∧ IsIntegralCohomologyEquiv g) ∧
      Nonempty (groupHomology (Rep.trivial ℤ K ℤ) 0 ≃+ ℤ) ∧
      (∀ m : ℕ, 0 < m →
        Nonempty (groupHomology (Rep.trivial ℤ K ℤ) (2 * m) ≃+ (Fin m → ZMod 2))) ∧
      (∀ k : ℕ,
        Nonempty (groupHomology (Rep.trivial ℤ K ℤ) (4 * k + 1) ≃+
          ZMod 4 × (Fin (2 * k + 1) → ZMod 2))) ∧
      (∀ k : ℕ,
        Nonempty (groupHomology (Rep.trivial ℤ K ℤ) (4 * k + 3) ≃+
          ZMod 3 × ZMod 4 × (Fin (2 * k + 2) → ZMod 2))) := by
  sorry

theorem mathoverflow_238770 :
    ∃ (K G H : Type) (_ : Group K) (_ : Group G) (_ : Group H),
      Infinite K ∧ Finite G ∧ Finite H ∧ ¬ Nonempty (G ≃* H) ∧
      ∃ (f : G →* K) (g : H →* K),
        Function.Injective f ∧ Function.Injective g ∧
          IsIntegralHomologyEquiv f ∧ IsIntegralHomologyEquiv g := by
  sorry

theorem perfect_family_homology_equiv (r : ℕ) (hr : 2 ≤ r) :
    ∃ (K : Type) (_ : Group K) (G : Fin r → Type) (_ : ∀ i, Group (G i)),
      Countable K ∧ Infinite K ∧ IsPerfectGroup K ∧
      (∀ i : Fin r, Finite (G i) ∧ IsPerfectGroup (G i)) ∧
      (∀ i j : Fin r, Nat.card (G i) = Nat.card (G j)) ∧
      (∀ i j : Fin r, i ≠ j → ¬ Nonempty (G i ≃* G j)) ∧
      ∀ i : Fin r, ∃ (f : G i →* K),
        Function.Injective f ∧ IsIntegralHomologyEquiv f ∧ IsIntegralCohomologyEquiv f := by
  sorry

theorem perfect_pair_mathoverflow_238770 :
    ∃ (K G H : Type) (_ : Group K) (_ : Group G) (_ : Group H),
      Countable K ∧ Infinite K ∧ IsPerfectGroup K ∧
      Finite G ∧ Finite H ∧ IsPerfectGroup G ∧ IsPerfectGroup H ∧
      Nat.card G = 126550947600 ∧ Nat.card H = 126550947600 ∧
      ¬ Nonempty (G ≃* H) ∧
      ∃ (f : G →* K) (g : H →* K),
        Function.Injective f ∧ Function.Injective g ∧
          IsIntegralHomologyEquiv f ∧ IsIntegralHomologyEquiv g ∧
          IsIntegralCohomologyEquiv f ∧ IsIntegralCohomologyEquiv g := by
  sorry

theorem abelian_rigidity_and_invariants
    {K G H : Type} [Group K] [Group G] [Group H]
    {f : G →* K} {g : H →* K}
    (hf : IsIntegralHomologyEquiv f) (hg : IsIntegralHomologyEquiv g) :
    Nonempty ((G ⧸ commutator G) ≃* (H ⧸ commutator H)) ∧
    (IsPerfectGroup G ↔ IsPerfectGroup K) ∧
    (IsPerfectGroup G ↔ IsPerfectGroup H) ∧
    (∀ n : ℕ, Nonempty (groupHomology (Rep.trivial ℤ G ℤ) n ≃+
      groupHomology (Rep.trivial ℤ H ℤ) n)) ∧
    ((∀ x y : G, x * y = y * x) → (∀ x y : H, x * y = y * x) → Nonempty (G ≃* H)) := by
  sorry

theorem coprime_semidirect_min_order_twenty_four
    (N S Q : Type) [Group N] [Group S] [Group Q] [Finite N] [Finite S] [Finite Q]
    (ρ : S →* MulAut N) (hNQ : Nat.Coprime (Nat.card N) (Nat.card Q))
    (π₁ π₂ : Q →* S) (hπ₁ : Function.Surjective π₁) (hπ₂ : Function.Surjective π₂)
    (hne : ¬ Nonempty ((N ⋊[ρ.comp π₁] Q) ≃* (N ⋊[ρ.comp π₂] Q))) :
    24 ≤ Nat.card (N ⋊[ρ.comp π₁] Q) ∧ 24 ≤ Nat.card (N ⋊[ρ.comp π₂] Q) := by
  sorry

theorem order_sixteen_cup_cube_obstruction :
    ∃ (G H : Type) (_ : Group G) (_ : Group H),
      Finite G ∧ Finite H ∧ Nat.card G = 16 ∧ Nat.card H = 16 ∧
      ¬ Nonempty (G ≃* H) ∧
      Nonempty (groupHomology (Rep.trivial ℤ G ℤ) 1 ≃+ (Fin 3 → ZMod 2)) ∧
      Nonempty (groupHomology (Rep.trivial ℤ H ℤ) 1 ≃+ (Fin 3 → ZMod 2)) ∧
      ∀ (K : Type) [Group K] (f : G →* K) (g : H →* K),
        ¬ (IsIntegralHomologyEquiv f ∧ IsIntegralHomologyEquiv g) := by
  sorry

end Mathoverflow238770

end
