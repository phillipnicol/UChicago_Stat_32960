# Run from the course root with Rscript code/01-admixture.R
library(ggplot2)
library(Rtsne)
set.seed(32960)
# Two large reference groups and a sparse, continuous ancestry gradient.
q <- c(rep(0, 250), seq(.01, .99, by = .01), rep(1, 250))
p <- 4000
a <- runif(p, .15, .85)
b <- pmin(.99, pmax(.01, a + rnorm(p, sd = .2)))
prob <- outer(1-q, a) + outer(q, b)
X <- matrix(rbinom(length(prob), 2, prob), nrow = length(q))
# Both displays use the same centered genotype matrix.
pc <- prcomp(X, rank. = 2)$x
ts <- Rtsne(X, pca = FALSE, perplexity = 30)$Y
# Orient each plot so that the two reference means lie on a horizontal line.
orient <- function(y, method) {
  left <- colMeans(y[q == 0, ])
  d <- colMeans(y[q == 1, ]) - left
  z <- sweep(y, 2, left) %*% cbind(d, c(-d[2], d[1])) / sum(d^2)
  data.frame(x = z[,1], y = z[,2], q, method)
}
df <- rbind(orient(pc, 'PCA'), orient(ts, 't-SNE'))
print(subset(df, q == .5)); print(aggregate(cbind(x,y) ~ method, subset(df, abs(q-.5)<.051), mean))
g <- ggplot(df, aes(x,y,colour=q)) +
  geom_point(size=2,alpha=.8) +
  geom_point(data=subset(df,q==.5),shape=21,colour='black', fill='#F4B942',size=4,stroke=1) +
  facet_wrap(~method) + coord_equal() +
  scale_colour_gradientn(colours=c('#19459B','#42A5C5','#F4B942','#DF6236','#971A48'),
    name='Ancestry from population B',labels=scales::label_percent(),
    guide=guide_colourbar(title.position='top',title.hjust=.5,barwidth=22,barheight=.65)) +
  theme_void(base_size=16) +
  theme(strip.text=element_text(face='bold'),legend.position='bottom',
        plot.margin=margin(12,15,10,15),panel.spacing=unit(2,'lines'))
ggsave('figures/01-admixture.png',g,width=11,height=4.3,dpi=180,bg='white',device=ragg::agg_png)
