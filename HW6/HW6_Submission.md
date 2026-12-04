# STAT 2223 Homework 6: Multiple Linear Regression with Categorical Predictors

**Name:** Wannie Zarwolo  **ID:** ____________________

All analyses use R (code in `HW6.R`) with α = 0.05.

---

## Problem 1: TET data, LOGACT21 vs. DOSAGE

Sample sizes: 19 rats at 0 mg/kg, 20 at 3 mg/kg and 20 at 6 mg/kg (n = 59).
Sample means of LOGACT21: 2.6697 (0), 2.6222 (3) and 2.7788 (6).

### 1a. Model

Y = β₀ + β₁D₃ + β₂D₆ + ε

- Y = LOGACT21, the log of the one-hour activity count at 21 days of age.
- D₃ = 1 if the rat received 3 mg/kg, and 0 otherwise.
- D₆ = 1 if the rat received 6 mg/kg, and 0 otherwise.
- Dose 0 is the reference group, so it has D₃ = D₆ = 0.
- β₀ = μ₀ is the mean LOGACT21 for control rats (0 mg/kg).
- β₁ = μ₃ − μ₀ is the difference in mean LOGACT21 between the 3 mg/kg group and the control group.
- β₂ = μ₆ − μ₀ is the difference in mean LOGACT21 between the 6 mg/kg group and the control group.
- ε is the random error, assumed independent N(0, σ²).

Fitted model: Ŷ = 2.6697 − 0.0474D₃ + 0.1092D₆

### 1b. Test for a dosage effect

- **H₀:** β₁ = β₂ = 0, which is the same as μ₀ = μ₃ = μ₆.
- **Hₐ:** at least one of β₁, β₂ is not 0, meaning at least one dosage mean differs.

Model comparison of `LOGACT21 ~ 1` against `LOGACT21 ~ DOSAGE`:

| Model | Residual df | SSE |
|---|---|---|
| Intercept only | 58 | 2.8595 |
| DOSAGE | 56 | 2.6020 |

**F = 2.771 with df = (2, 56), p = 0.0712**

**Conclusion:** p = 0.071 > 0.05, so we fail to reject H₀. At the 5% level there is not enough evidence that mean log activity count at 21 days differs among the 0, 3 and 6 mg/kg triethyltin doses. The 6 mg/kg group has the highest sample mean, but the difference is not statistically significant.

---

## Problem 2: TET data, DOSAGE and SEX

### 2a. Two-factor model with interaction

Let S = 1 for a male rat and 0 for a female (females are the reference). D₃ and D₆ are defined as in Problem 1.

Y = β₀ + β₁D₃ + β₂D₆ + β₃S + β₄(D₃·S) + β₅(D₆·S) + ε

- β₀ is the mean for female rats at 0 mg/kg.
- β₁ and β₂ are the dose effects (3 vs. 0 and 6 vs. 0) for females.
- β₃ is the male − female difference at 0 mg/kg.
- β₄ and β₅ measure how much the male − female difference at 3 and 6 mg/kg differs from the difference at 0 mg/kg.
- ε is independent N(0, σ²).

Fitted model: Ŷ = 2.6623 − 0.0226D₃ + 0.1459D₆ + 0.0156S − 0.0505D₃S − 0.0743D₆S

### 2b. Interaction test: is the sex effect the same at all doses?

- **H₀:** β₄ = β₅ = 0. The male − female difference is the same at every dosage, so there is no interaction.
- **Hₐ:** at least one of β₄, β₅ is not 0. The sex effect depends on dosage.

Reduced model: `LOGACT21 ~ DOSAGE + SEX`. Full model: `LOGACT21 ~ DOSAGE * SEX`.

| Model | Residual df | SSE |
|---|---|---|
| Additive | 55 | 2.5914 |
| Interaction | 53 | 2.5775 |

**F = 0.143 with df = (2, 53), p = 0.867**

**Conclusion:** p = 0.867 > 0.05, so we fail to reject H₀. There is no evidence of a dosage × sex interaction, which means the effect of sex on mean LOGACT21 is consistent across the three dosage levels. The interaction terms can be dropped.

### 2c. Dosage effect after accounting for sex (additive model)

Model: Y = β₀ + β₁D₃ + β₂D₆ + β₃S + ε

Fitted model: Ŷ = 2.6824 − 0.0467D₃ + 0.1099D₆ − 0.0267S

- **H₀:** β₁ = β₂ = 0. After controlling for sex, dosage has no effect on mean LOGACT21.
- **Hₐ:** at least one of β₁, β₂ is not 0.

Reduced model: `LOGACT21 ~ SEX`. Full model: `LOGACT21 ~ DOSAGE + SEX`.

| Model | Residual df | SSE |
|---|---|---|
| SEX only | 57 | 2.8495 |
| DOSAGE + SEX | 55 | 2.5914 |

**F = 2.739 with df = (2, 55), p = 0.0735**

**Conclusion:** p = 0.073 > 0.05, so we fail to reject H₀. After accounting for sex, dosage level does not have a statistically significant effect on mean log activity count at 21 days.

For reference, sex given dosage is also not significant: F(1, 55) = 0.224, p = 0.638.

---

## Problem 3: Blood pressure data, SBP vs. QUET and SMK (n = 32)

### 3a. Interaction model

SBP = β₀ + β₁·QUET + β₂·SMK + β₃·(QUET × SMK) + ε, where SMK = 1 for a smoker and 0 for a nonsmoker, and ε is independent N(0, σ²).

- **Nonsmokers (SMK = 0):** E(SBP) = β₀ + β₁·QUET
- **Smokers (SMK = 1):** E(SBP) = (β₀ + β₂) + (β₁ + β₃)·QUET

β₂ shifts the intercept for smokers. The interaction coefficient β₃ changes the slope: QUET's slope is β₁ for nonsmokers and β₁ + β₃ for smokers. If β₃ ≠ 0, the two lines have different slopes, so they are not parallel. In that case the effect of body size on SBP depends on smoking status. If β₃ = 0, the lines are parallel.

### 3b. Fitted interaction model

| Term | Estimate | SE | t p-value |
|---|---|---|---|
| Intercept | 49.312 | 19.972 | 0.020 |
| QUET | 26.303 | 5.704 | < 0.001 |
| SMK1 | 29.944 | 24.164 | 0.226 |
| QUET:SMK1 | −6.185 | 6.932 | 0.380 |

R² = 0.651

- **Nonsmokers:** SBP-hat = 49.31 + 26.30·QUET
- **Smokers:** SBP-hat = (49.31 + 29.94) + (26.30 − 6.18)·QUET = **79.26 + 20.12·QUET**

**How they differ:**
- The smokers' line has an intercept about 29.9 mmHg higher.
- The smokers' line has a slope about 6.2 mmHg per QUET unit smaller. Each 1-unit increase in QUET raises predicted SBP by about 26.3 for nonsmokers and about 20.1 for smokers.
- Over the observed QUET range (about 2.4 to 4.6), smokers have higher predicted SBP. The lines would only meet at QUET ≈ 29.94 / 6.18 ≈ 4.84, which is just above the data.

### 3c. Should SMK be added after QUET?

- Reduced model: SBP = β₀ + β₁·QUET + ε
- Full (additive) model: SBP = β₀ + β₁·QUET + β₂·SMK + ε
- **H₀:** β₂ = 0. After accounting for QUET, smoking status is not related to mean SBP.
- **Hₐ:** β₂ ≠ 0.

| Model | Residual df | SSE |
|---|---|---|
| QUET only | 30 | 2888.02 |
| QUET + SMK | 29 | 2305.60 |

**F = 7.326 with df = (1, 29), p = 0.0113**

The fitted additive model is SBP-hat = 63.88 + 22.12·QUET + 8.57·SMK.

**Conclusion:** p = 0.011 < 0.05, so we reject H₀. After accounting for body size, smoking status significantly improves the prediction of SBP. At the same QUET, smokers' mean SBP is about 8.6 mmHg higher than nonsmokers'. Smoking status should be in the model.

### 3d. Does the effect of QUET depend on smoking status?

- Reduced (additive) model: SBP = β₀ + β₁·QUET + β₂·SMK + ε
- Full (interaction) model: SBP = β₀ + β₁·QUET + β₂·SMK + β₃·QUET·SMK + ε
- **H₀:** β₃ = 0. The slopes are equal, so the lines are parallel.
- **Hₐ:** β₃ ≠ 0. The slope of QUET differs between smokers and nonsmokers.

| Model | Residual df | SSE |
|---|---|---|
| Additive | 29 | 2305.60 |
| Interaction | 28 | 2241.86 |

**F = 0.796 with df = (1, 28), p = 0.380**

**Conclusion:** p = 0.380 > 0.05, so we fail to reject H₀. There is no significant evidence that the relationship between body size and SBP differs for smokers and nonsmokers. A parallel-lines (additive) model with QUET and SMK is adequate.


---

## Appendix: R Code

```r
# STAT 2223 Homework 6 - Multiple Linear Regression with Categorical Predictors
# Name: Wannie Zarwolo
# alpha = 0.05 throughout

############################################################
# Problems 1 & 2: TET data
############################################################
tet <- read.table("TET.txt", header = TRUE)
tet$DOSAGE <- factor(tet$DOSAGE, levels = c(0, 3, 6))   # reference = 0 mg/kg
tet$SEX    <- factor(tet$SEX)                           # reference = Female
str(tet)
tapply(tet$LOGACT21, tet$DOSAGE, mean)
with(tet, tapply(LOGACT21, list(DOSAGE, SEX), mean))

# ---- 1b: one-way model, overall F test for DOSAGE ----
m_null <- lm(LOGACT21 ~ 1, data = tet)
m1     <- lm(LOGACT21 ~ DOSAGE, data = tet)
summary(m1)
anova(m_null, m1)          # F(2, 56)

# ---- 2b: interaction test ----
m_add <- lm(LOGACT21 ~ DOSAGE + SEX, data = tet)
m_int <- lm(LOGACT21 ~ DOSAGE * SEX, data = tet)
summary(m_int)
anova(m_add, m_int)        # F(2, 53)

# ---- 2c: DOSAGE after accounting for SEX (no interaction) ----
m_sex <- lm(LOGACT21 ~ SEX, data = tet)
summary(m_add)
anova(m_sex, m_add)        # F(2, 55)

############################################################
# Problem 3: blood pressure data
############################################################
bp <- read.table("bloodpressure1-1.txt", header = TRUE)
bp$SMK <- factor(bp$SMK, levels = c(0, 1))   # 0 = nonsmoker (reference)

# ---- 3b: interaction model ----
bp_int <- lm(SBP ~ QUET * SMK, data = bp)
summary(bp_int)
b <- coef(bp_int)
cat("Nonsmokers: SBP-hat =", round(b[1], 3), "+", round(b[2], 3), "* QUET\n")
cat("Smokers:    SBP-hat =", round(b[1] + b[3], 3), "+", round(b[2] + b[4], 3), "* QUET\n")

# ---- 3c: QUET only vs. additive ----
bp_q   <- lm(SBP ~ QUET, data = bp)
bp_add <- lm(SBP ~ QUET + SMK, data = bp)
summary(bp_add)
anova(bp_q, bp_add)        # F(1, 29)

# ---- 3d: additive vs. interaction ----
anova(bp_add, bp_int)      # F(1, 28)

# Optional plot
plot(SBP ~ QUET, data = bp, pch = ifelse(SMK == 1, 16, 1),
     main = "SBP vs QUET by smoking status")
abline(b[1], b[2], lty = 2)
abline(b[1] + b[3], b[2] + b[4], lty = 1)
legend("topleft", c("Nonsmoker", "Smoker"), pch = c(1, 16), lty = c(2, 1))
```
