import Mathlib.Analysis.Matrix.Order
import Mathlib.Combinatorics.SimpleGraph.Hasse
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix

/-- Spectral absolute value of a real symmetric matrix. -/
noncomputable def GuerreroRemark6.matAbs {V : Type} [Fintype V] [DecidableEq V]
    (M : Matrix V V ℝ) : Matrix V V ℝ :=
  cfc (fun x : ℝ => |x|) M

/-- Adjacency energy at a vertex. -/
noncomputable def GuerreroRemark6.vertexEnergy {V : Type} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] (v : V) : ℝ :=
  GuerreroRemark6.matAbs (G.adjMatrix ℝ) v v

/-- Diagonal matrix of inverse square roots of vertex degrees. -/
noncomputable def GuerreroRemark6.degInvSqrt {V : Type} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] : Matrix V V ℝ :=
  Matrix.diagonal fun v => 1 / Real.sqrt (G.degree v)

/-- The normalized Laplacian. -/
noncomputable def GuerreroRemark6.normLap {V : Type} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] : Matrix V V ℝ :=
  1 - GuerreroRemark6.degInvSqrt G * G.adjMatrix ℝ * GuerreroRemark6.degInvSqrt G

/-- Normalized Laplacian energy at a vertex. -/
noncomputable def GuerreroRemark6.normLapVertexEnergy {V : Type} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] (v : V) : ℝ :=
  GuerreroRemark6.matAbs (GuerreroRemark6.normLap G - 1) v v

/-- Guerrero, arXiv:2201.01252v1, Remark 6, p. 13. -/
def wishpool_target_prop : Prop :=
  ∀ (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj],
    G.Connected → ∀ v : V,
      (G.minDegree : ℝ) * GuerreroRemark6.normLapVertexEnergy G v ≤
          GuerreroRemark6.vertexEnergy G v ∧
        GuerreroRemark6.vertexEnergy G v ≤
          (G.maxDegree : ℝ) * GuerreroRemark6.normLapVertexEnergy G v
