# STAT 32960, Section 2.2: Sample principal components
# Run from examples/ with Rscript 02-sample-pca.R or step through in R.

# Each row is a flower. All three measurements are in centimeters.
X <- as.matrix(iris[, c("Sepal.Length", "Sepal.Width", "Petal.Length")])
n <- nrow(X)
print(head(X))

# Center each column and retain the original measurement units.
X_centered <- scale(X, center = TRUE, scale = FALSE)
Sigma_hat <- crossprod(X_centered) / n

# The columns of V are the sample PC directions, in order of decreasing variance.
eig <- eigen(Sigma_hat, symmetric = TRUE)
V <- eig$vectors
dimnames(V) <- list(colnames(X), c("PC1", "PC2", "PC3"))
cat("\nSample PC directions (one per column)\n")
print(round(V, 3))

# Each entry Z[i, k] is the projection of centered flower i onto direction k.
Z <- X_centered %*% V
cat("\nSample PC scores for the first six flowers\n")
print(round(head(Z), 3))

# The sample variance of each score column equals its eigenvalue.
lambda <- eig$values
pve <- lambda / sum(lambda)
cat("\nVariance explained\n")
explained <- cbind(Eigenvalue = lambda, Proportion = pve,
                  Cumulative = cumsum(pve))
rownames(explained) <- colnames(V)
print(round(explained, 4))

# The same analysis using R's built-in PCA function.
fit <- prcomp(X, center = TRUE, scale. = FALSE)
directions <- fit$rotation
scores <- fit$x

# prcomp uses n - 1. Convert the variances to the 1/n convention above.
variances <- fit$sdev^2 * (n - 1) / n

# A direction and its scores can both change sign between implementations.
signs <- sign(colSums(V * directions))
stopifnot(isTRUE(all.equal(lambda, variances)),
          isTRUE(all.equal(V, sweep(directions, 2, signs, "*"))),
          isTRUE(all.equal(Z, sweep(scores, 2, signs, "*"))))

# Rscript saves both plots in the course figures/ folder.
# Interactive sessions display them in the graphics window instead.
if (!interactive()) {
  script <- sub("^--file=", "", grep("^--file=", commandArgs(), value = TRUE))
  figures <- file.path(dirname(normalizePath(script)), "..", "figures")
  dir.create(figures, showWarnings = FALSE)
  pdf(file.path(figures, "02-scree.pdf"), width = 5.5, height = 4.6,
      pointsize = 14)
}

# Scree plot with the percentage of variance explained by each PC.
k <- seq_along(lambda)
plot(k, lambda, type = "o", pch = 19, lwd = 2, col = "#800000",
     xaxt = "n", xlim = c(0.7, 3.3), ylim = c(0, 1.22 * max(lambda)),
     xlab = "Principal component", ylab = expression("Sample eigenvalue"~(cm^2)),
     main = "Scree plot", bty = "l", las = 1)
axis(1, at = k, labels = colnames(V))
text(k + c(0, 0.2, 0), lambda, labels = sprintf("%.1f%%", 100 * pve), pos = 3)

if (!interactive()) {
  invisible(dev.off())
  pdf(file.path(figures, "02-iris-scores.pdf"), width = 6.1, height = 4.6,
      pointsize = 14)
}

# Plot one point per flower. Species labels play no role in fitting PCA.
cols <- c("#0072B2", "#D55E00", "#008564")
sp <- iris$Species
labels <- sprintf("PC%d (%.1f%%)", k, 100 * pve)
plot(scores[, 1], scores[, 2], col = cols[sp], pch = 16, ylim = c(-1.5, 2),
     xlab = labels[1], ylab = labels[2], main = "Sample PC scores",
     bty = "l", las = 1)
legend("top", levels(sp), col = cols, pch = 16, horiz = TRUE, bty = "n",
       cex = 0.85)
if (!interactive()) invisible(dev.off())
