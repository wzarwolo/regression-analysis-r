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
