import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
import Mathlib.Data.Matrix.Mul

open Matrix

/-- The weighted in-degree at vertex `j`. -/
def MoutsinasBalance.inDegree {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (j : Fin n) : ℝ :=
  ∑ i, A i j

/-- The in-degree Laplacian transposed, acting on forward levels. -/
def MoutsinasBalance.forwardOperator {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) :
    Matrix (Fin n) (Fin n) ℝ :=
  (Matrix.diagonal (MoutsinasBalance.inDegree A) - A)ᵀ

/-- The least-squares residual in Definition 3.1. -/
noncomputable def MoutsinasBalance.residual {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ)
    (x : Fin n → ℝ) : ℝ :=
  ‖(WithLp.toLp 2 (MoutsinasBalance.forwardOperator A *ᵥ x - MoutsinasBalance.inDegree A) :
    EuclideanSpace ℝ (Fin n))‖

/-- A forward level vector has least Euclidean norm among least-squares minimizers. -/
def MoutsinasBalance.IsForwardLevels {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ)
    (g : Fin n → ℝ) : Prop :=
  (∀ x, MoutsinasBalance.residual A g ≤ MoutsinasBalance.residual A x) ∧
    ∀ x, (∀ y, MoutsinasBalance.residual A x ≤ MoutsinasBalance.residual A y) →
      ‖(WithLp.toLp 2 g : EuclideanSpace ℝ (Fin n))‖ ≤
        ‖(WithLp.toLp 2 x : EuclideanSpace ℝ (Fin n))‖

/-- The sum of the arc weights. -/
def MoutsinasBalance.totalWeight {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : ℝ :=
  ∑ i, ∑ j, A i j

/-- The coefficient in Definition 3.2, with mean zero for an empty arc set.
Apply it to the transpose for backward levels. -/
noncomputable def MoutsinasBalance.forwardDemocracy {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ)
    (g : Fin n → ℝ) : ℝ :=
  1 - (∑ i, ∑ j, A i j * (g j - g i)) / MoutsinasBalance.totalWeight A

/-- Connectivity of the undirected graph underlying the positive arcs. -/
def MoutsinasBalance.WeaklyConnected {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : Prop :=
  (SimpleGraph.fromRel fun i j : Fin n => 0 < A i j).Connected

/-- Moutsinas et al., Conjecture 3.6, second bullet. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (A : Matrix (Fin n) (Fin n) ℝ), (∀ i j, 0 ≤ A i j) → (∀ i, A i i = 0) →
    MoutsinasBalance.WeaklyConnected A →
    ∀ g γ, MoutsinasBalance.IsForwardLevels A g → MoutsinasBalance.IsForwardLevels Aᵀ γ →
      ((MoutsinasBalance.forwardDemocracy A g = 1 ∧
        MoutsinasBalance.forwardDemocracy Aᵀ γ = 1) ↔
        ∀ i, MoutsinasBalance.inDegree A i = MoutsinasBalance.inDegree Aᵀ i)
