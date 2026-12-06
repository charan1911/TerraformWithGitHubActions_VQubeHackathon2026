resource "helm_release" "sonarqube" {
  name             = "sonarqube"
  repository        = "https://SonarSource.github.io/helm-chart-sonarqube"
  chart            = "sonarqube"
  namespace         = "sonarqube"
  create_namespace = true
}