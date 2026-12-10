-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Recurrence.Algebraic.HannaA300595Integrality

theorem wishpool_solution : wishpool_target_prop := by
  have h := D5.S1.Recurrence.Algebraic.HannaA300595Integrality.result
  unfold wishpool_target_prop
  exact ⟨h.1, fun F hF => (h.2 F hF).1⟩
