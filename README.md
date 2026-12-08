
# krrpractice

Gaussian kernel을 이용한 Kernel Ridge Regression 패키지입니다.

## 사용 예시

### 1. 데이터 시뮬레이션

``` r
library(krrpractice)
set.seed(1)
x = seq(0, 1, length.out = 50)
y = sin(2 * pi * x) + rnorm(50, sd = 0.1)
```

### 2. 적합

``` r
fit = krr_fit(x, y, rho = 10, lambda = 0.001)
class(fit)
```

    ## [1] "krr"

### 3. 예측

``` r
predict(fit, c(0.25, 0.75))
```

    ## [1]  1.007969 -0.986103
