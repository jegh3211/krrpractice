#' KRR 적합
#'
#' @description Gaussian kernel로 KRR을 적합해서 alpha를 구한다.
#' @param X 설명변수 행렬
#' @param y 반응변수 벡터
#' @param rho 커널 폭 모수
#' @param lambda 벌점 모수
#' @return "krr" 클래스 객체
#' @rdname fit
#' @export
krr_fit = function(X, y, rho = 1, lambda = 1e-4) {
  X = as.matrix(X)
  n = nrow(X)
  K = kernel_matrix(X, X, rho)
  alpha = solve(K + lambda * diag(n), y)
  obj = list(alpha = alpha, X = X, rho = rho, lambda = lambda)
  class(obj) = "krr"
  obj
}

kernel_matrix = function(X1, X2, rho) {
  X1 = as.matrix(X1)
  X2 = as.matrix(X2)
  K = matrix(0, nrow(X1), nrow(X2))
  for (i in 1:nrow(X1)) {
    for (j in 1:nrow(X2)) {
      K[i, j] = exp(-rho * sum((X1[i, ] - X2[j, ])^2))
    }
  }
  K
}
