import Mathlib.Combinatorics.SimpleGraph.LapMatrix
import Mathlib.Combinatorics.SimpleGraph.Acyclic
import Mathlib.LinearAlgebra.Matrix.Charpoly.Basic

open scoped BigOperators

def ShapiroQuarticInversion.endpointSet {n : ℕ}
    (edges : Finset (Sym2 (Fin n))) : Finset (Fin n) :=
  edges.biUnion Sym2.toFinset

def ShapiroQuarticInversion.endpointGraph {n : ℕ}
    (edges : Finset (Sym2 (Fin n))) :
    SimpleGraph {v : Fin n // v ∈ ShapiroQuarticInversion.endpointSet edges} :=
  (SimpleGraph.fromEdgeSet (edges : Set (Sym2 (Fin n)))).induce
    (ShapiroQuarticInversion.endpointSet edges : Set (Fin n))

noncomputable def ShapiroQuarticInversion.supportCount {n h : ℕ}
    (G : SimpleGraph (Fin n)) (F : SimpleGraph (Fin h)) : ℕ := by
  classical
  exact (G.edgeFinset.powerset.filter fun edges =>
    Nonempty (ShapiroQuarticInversion.endpointGraph edges ≃g F)).card

def ShapiroQuarticInversion.fixedPoints {n : ℕ} (σ : Equiv.Perm (Fin n)) : ℕ :=
  (Finset.univ.filter fun v => σ v = v).card

def ShapiroQuarticInversion.twoCycles {n : ℕ} (σ : Equiv.Perm (Fin n)) : ℕ :=
  σ.cycleType.count 2

def ShapiroQuarticInversion.character {n : ℕ} (σ : Equiv.Perm (Fin n)) : ℤ :=
  ((ShapiroQuarticInversion.fixedPoints σ).choose 2 : ℤ) +
    (ShapiroQuarticInversion.twoCycles σ : ℤ) -
    (ShapiroQuarticInversion.fixedPoints σ : ℤ)

def ShapiroQuarticInversion.edgeSwap {n : ℕ} : Sym2 (Fin n) → Equiv.Perm (Fin n) :=
  Sym2.lift ⟨Equiv.swap, Equiv.swap_comm⟩

noncomputable def ShapiroQuarticInversion.moment {n : ℕ}
    (G : SimpleGraph (Fin n)) (r : ℕ) : ℤ := by
  classical
  exact ∑ w : Fin r → G.edgeFinset,
    ShapiroQuarticInversion.character
      ((List.ofFn fun i => ShapiroQuarticInversion.edgeSwap (w i).val).prod)

def ShapiroQuarticInversion.noIsolated {n : ℕ} (G : SimpleGraph (Fin n)) : Prop :=
  ∀ v, ∃ w, G.Adj v w

def wishpool_target_prop : Prop := by
  classical
  exact ∀ (n : ℕ), 4 ≤ n → ∀ (T T' : SimpleGraph (Fin n)), T.IsTree → T'.IsTree →
    (T.lapMatrix ℤ).charpoly = (T'.lapMatrix ℤ).charpoly →
    (∀ (h : ℕ) (F : SimpleGraph (Fin h)), ShapiroQuarticInversion.noIsolated F → F.IsAcyclic →
      F.edgeFinset.card ≤ 3 →
      ShapiroQuarticInversion.supportCount T F = ShapiroQuarticInversion.supportCount T' F) →
    (∀ r ∈ ({2, 3, 4} : Finset ℕ),
      ShapiroQuarticInversion.moment T r = ShapiroQuarticInversion.moment T' r) →
    ∀ (h : ℕ) (F : SimpleGraph (Fin h)), ShapiroQuarticInversion.noIsolated F → F.IsAcyclic →
      F.edgeFinset.card = 4 →
      ShapiroQuarticInversion.supportCount T F = ShapiroQuarticInversion.supportCount T' F
