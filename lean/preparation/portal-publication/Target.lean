import Mathlib

open Matrix
open scoped ComplexOrder

noncomputable def gaussianAtemporalityOmega : Matrix (Fin 2) (Fin 2) ℝ :=
  !![0, 1; -1, 0]

def gaussianAtemporalityCovariance (VA VB C : Matrix (Fin 2) (Fin 2) ℝ) :
    Matrix (Fin 2 ⊕ Fin 2) (Fin 2 ⊕ Fin 2) ℝ :=
  fromBlocks VA C Cᵀ VB

def gaussianAtemporalityStandardForm (VA VB : Matrix (Fin 2) (Fin 2) ℝ) : Prop :=
  VA.IsDiag ∧ VB.IsDiag

noncomputable def gaussianAtemporalityPhysical (VA VB C : Matrix (Fin 2) (Fin 2) ℝ) : Prop :=
  ((gaussianAtemporalityCovariance VA VB C).map Complex.ofReal +
    Complex.I • (fromBlocks gaussianAtemporalityOmega 0 0 gaussianAtemporalityOmega).map
      Complex.ofReal).PosSemidef

noncomputable def gaussianAtemporalityForwardX (VA VB C : Matrix (Fin 2) (Fin 2) ℝ) :
    Matrix (Fin 2) (Fin 2) ℂ :=
  let T := Cᵀ * VA⁻¹
  let N := VB - Cᵀ * VA⁻¹ * C
  N.map Complex.ofReal + Complex.I • gaussianAtemporalityOmega.map Complex.ofReal -
    Complex.I • (T * gaussianAtemporalityOmega * Tᵀ).map Complex.ofReal

noncomputable def gaussianAtemporalityInBothDirections (VA VB C : Matrix (Fin 2) (Fin 2) ℝ) :
    Prop :=
  ¬ (gaussianAtemporalityForwardX VA VB C).PosSemidef ∧
    ¬ (gaussianAtemporalityForwardX VB VA Cᵀ).PosSemidef

noncomputable def gaussianAtemporalityPartialTransposeA (VA VB C : Matrix (Fin 2) (Fin 2) ℝ) :
    Matrix (Fin 2 ⊕ Fin 2) (Fin 2 ⊕ Fin 2) ℝ :=
  let Λ : Matrix (Fin 2 ⊕ Fin 2) (Fin 2 ⊕ Fin 2) ℝ := fromBlocks (diagonal ![1, -1]) 0 0 1
  Λ * gaussianAtemporalityCovariance VA VB C * Λ

noncomputable def gaussianAtemporalityEntangled (VA VB C : Matrix (Fin 2) (Fin 2) ℝ) : Prop :=
  ¬ ((gaussianAtemporalityPartialTransposeA VA VB C).map Complex.ofReal +
    Complex.I • (fromBlocks gaussianAtemporalityOmega 0 0 gaussianAtemporalityOmega).map
      Complex.ofReal).PosSemidef

noncomputable def wishpool_target_prop : Prop :=
  ∀ VA VB C : Matrix (Fin 2) (Fin 2) ℝ,
    gaussianAtemporalityStandardForm VA VB →
    gaussianAtemporalityPhysical VA VB C →
    gaussianAtemporalityInBothDirections VA VB C →
    gaussianAtemporalityEntangled VA VB C
