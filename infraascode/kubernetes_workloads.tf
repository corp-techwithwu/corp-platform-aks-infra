module "kubernetes_workloads" {
  source = "./modules/kubernetes_workloads"

  environment           = var.environment
  kubernetes_namespaces = var.kubernetes_namespaces

  depends_on = [module.aks_platform]
}
