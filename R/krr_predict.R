#' KRR 예측
#'
#' @description krr 객체로 새 데이터의 예측값을 계산한다.
#' @param object krr_fit()이 만든 krr 객체
#' @param newdata 예측할 새 데이터
#' @param ... 추가 인자 (사용 안 함)
#' @return 예측값 벡터
#' @importFrom stats predict
#' @rdname predict
#' @export
predict.krr = function(object, newdata, ...) {
  K_new = kernel_matrix(newdata, object$X, object$rho)
  as.vector(K_new %*% object$alpha)
}
