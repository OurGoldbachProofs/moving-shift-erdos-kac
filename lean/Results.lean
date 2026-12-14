import AllScalesEPSElliott.Community.AllDischargedInputs
import Item4.Relative

/-!
Local limit laws with the four analytic arguments discharged.
The original statements and their quantifier order are preserved.
-/

set_option autoImplicit false
set_option relaxedAutoImplicit false
set_option Elab.async false

open AllScalesEPSElliott AllScalesEPSElliott.Community Filter Real
open scoped Classical Topology

namespace ElliottItem4

theorem moving_shift_joint_erdos_kac_unconditional :
    ∃ c : ℝ, 0 < c ∧ ∀ l : ℕ, 1 ≤ l → ∃ C X₀ : ℝ, 0 < C ∧ 16 ≤ X₀ ∧ ∀ X : ℝ, X₀ ≤ X →
      ∀ h : ℕ, allowedShift c X h → ∀ (b : ℤ) (m₁ m₂ : PrimeCountMode) (k₁ k₂ : ℤ),
        |((l : ℝ) / X) * (countJointAP X l h b m₁ m₂ k₁ k₂ : ℝ) -
          gaussian2D (log (log X)) k₁ k₂| ≤ C / (log (log X)) ^ (9 / 8 : ℝ) :=
  moving_shift_joint_erdos_kac
    proved_mod_five_theta_input proved_coleman_vk_input
    proved_mrt_short_exp_input proved_oai007_input

theorem moving_shift_joint_erdos_kac_relative_unconditional :
    ∃ c : ℝ, 0 < c ∧ ∀ l : ℕ, 1 ≤ l → ∃ C X₀ : ℝ, 0 < C ∧ 16 ≤ X₀ ∧ ∀ X : ℝ, X₀ ≤ X →
      ∀ h : ℕ, allowedShift c X h → ∀ (b : ℤ) (m₁ m₂ : PrimeCountMode) (k₁ k₂ : ℤ) (δ : ℝ),
        0 < δ → δ < 1/8 →
        let u := log (log X)
        (((k₁ : ℝ) - u)^2 + ((k₂ : ℝ) - u)^2) / (2*u) ≤ (1/8 - δ) * log u →
        |(((l : ℝ) / X) * (countJointAP X l h b m₁ m₂ k₁ k₂ : ℝ)) / gaussian2D u k₁ k₂ - 1| ≤
          C / u ^ δ :=
  moving_shift_joint_erdos_kac_relative
    proved_mod_five_theta_input proved_coleman_vk_input
    proved_mrt_short_exp_input proved_oai007_input

end ElliottItem4
