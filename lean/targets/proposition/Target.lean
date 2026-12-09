import Mathlib.Combinatorics.SimpleGraph.Connectivity.Subgraph
import Mathlib.Combinatorics.SimpleGraph.Metric

/-- In a connected graph, this equality describes membership in a shortest-path interval. -/
def hellmuthBetween {V : Type*} (G : SimpleGraph V) (a z b : V) : Prop :=
  G.dist a z + G.dist z b = G.dist a b

/-- A median lies in all three pairwise shortest-path intervals. -/
def hellmuthMedian {V : Type*} (G : SimpleGraph V) (a x y z : V) : Prop :=
  hellmuthBetween G a z x ∧ hellmuthBetween G a z y ∧ hellmuthBetween G x z y

/-- A medico vertex has a unique median with every pair of other distinct vertices. -/
def hellmuthMedico {V : Type*} (G : SimpleGraph V) (a : V) : Prop :=
  ∀ ⦃x y : V⦄, a ≠ x → a ≠ y → x ≠ y → ∃! z : V, hellmuthMedian G a x y z

/-- A geodesically convex subgraph contains the vertices and edges of every ambient geodesic. -/
def hellmuthGeodesicallyConvex {V : Type*} {G : SimpleGraph V} (H : G.Subgraph) : Prop :=
  ∀ ⦃x y : V⦄, x ∈ H.verts → y ∈ H.verts →
    ∀ p : G.Walk x y, p.length = G.dist x y → p.toSubgraph ≤ H

/-- Hellmuth and Thekkumpadan Puthiyaveedu, Problem 3, for nonempty convex subgraphs. -/
def wishpool_target_prop : Prop :=
  ∀ {V : Type*} {G : SimpleGraph V}, G.Connected → ∀ {a : V}, hellmuthMedico G a →
    ∀ {H : G.Subgraph}, hellmuthGeodesicallyConvex H → H.verts.Nonempty →
      H.coe.Connected ∧ ∃ v : H.verts, hellmuthMedico H.coe v
