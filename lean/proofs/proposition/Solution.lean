-- trureturing-ref: b253d330cf4d798996da941c53ba792e34f46e40
import Target
import D5.S3.Quantum.Measurements.ProjectiveToricDesignNonGroup

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro conjecture
  refine D5.S3.Quantum.Measurements.ProjectiveToricDesignNonGroup.result ?_
  intro d hd X hRep hCard hDesign hOverlap _hZero
  refine conjecture d hd X (fun _ => 1) hRep hCard ?_ hOverlap
  refine ⟨fun _ _ => zero_le_one, ?_⟩
  intro a₁ a₂ b₁ b₂
  simpa only [Complex.ofReal_one, one_mul] using hDesign a₁ a₂ b₁ b₂
