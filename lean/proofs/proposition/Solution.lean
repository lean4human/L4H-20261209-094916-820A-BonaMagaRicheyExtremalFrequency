-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22
import Target
import D5.S1.Words.Forbidden.BonaMagaRicheyExtremalFrequency

open D5.S1.Words.Forbidden.BonaMagaRicheyExtremalFrequency (claim result)

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  change ¬ claim
  exact result
