-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Combinatorics.Graph.Roommates.GrowthTransfer

-- The archived target and the fixed source model use identical labelled
-- profiles, ranks, matching predicates, and finite probability measures.
private theorem mertensRangeTwo_probability_eq (n : ℕ) :
    MertensRangeTwo.solutionProbability n =
      D5.S3.Combinatorics.Graph.Roommates.SourceModel.solutionProbability n := by
  rfl

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  simpa only [mertensRangeTwo_probability_eq] using
    D5.S3.Combinatorics.Graph.Roommates.GrowthTransfer.result
