# Orthographic view of a rolled sheet and the same points in intrinsic coordinates.
set.seed(32960)
n <- 2400
theta <- runif(n, 1.5*pi, 4.5*pi)
height <- runif(n, -10, 10)
x <- theta*cos(theta)
y <- theta*sin(theta)
angle <- pi/14
depth <- height*cos(angle) - x*sin(angle)
i <- order(depth)
color <- hcl.colors(256, "Viridis", rev=TRUE)[cut(theta, 256)]
arc <- (theta*sqrt(1+theta^2) + asinh(theta))/2
ragg::agg_png("figures/01-swiss-roll.png", width=2100, height=850, res=200)
par(mfrow=c(1,2), mar=c(.25,.4,1.9,.4), family="sans")
plot(x[i]*cos(angle)+height[i]*sin(angle), y[i], col=color[i], pch=16,
     cex=.63, asp=1, axes=FALSE, ann=FALSE)
title("Swiss roll in 3D", line=.1, cex.main=1.1)
plot(arc,height,col=color,pch=16,cex=.63,axes=FALSE,ann=FALSE)
title("Unrolled coordinates", line=.1, cex.main=1.1)
dev.off()
