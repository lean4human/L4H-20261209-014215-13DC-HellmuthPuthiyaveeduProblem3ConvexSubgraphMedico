-- trureturing-ref: 63185f022feaf2e0fd83ec4ad53ca657f4ea77f2
import Target
import D5.S3.Combinatorics.Graph.Distances.MedicoConvexSubgraph

open D5.S3.Combinatorics.Graph.Distances.MedicoConvexSubgraph

theorem wishpool_solution : wishpool_target_prop := by
  intro V G hG a ha H hconv hne
  exact convex_subgraph_has_medico hG ha hconv hne
