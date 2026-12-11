-- trureturing-ref: 5c944556f920f3b2806b458e82866ad0544e7b5b
import Target
import D5.S3.Arith.Congruence.SquareTriangularMultipliers

theorem wishpool_solution : wishpool_target_prop := by
  intro n
  exact (D5.S3.Arith.Congruence.SquareTriangularMultipliers.result.1 n).1
