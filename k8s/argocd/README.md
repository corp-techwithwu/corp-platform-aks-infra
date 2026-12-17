# Argo CD

Install Argo CD with the pinned upstream Helm chart:

```powershell
helmfile -f k8s/argocd/helmfile.yaml -e dev apply
```

For production, use `-e prod`. Then apply the supply project and application:

```powershell
kubectl apply -f k8s/argocd/app-project.yaml -f k8s/argocd/application.yaml
```

The application reads `apps/corp-bu-supply` from this repository. The repository
URL is its Git clone URL; the directory is configured separately as the
Application's `spec.source.path`. The application manifests currently target
the dev Argo CD namespace and supply namespace. For production, change those
namespace fields to `argocd-prod` and `corp-bu-supply-prod`.
The target directory is not present in this repository yet; add the supply
workload manifests there before syncing the Application.

Terraform provisions AKS but does not install Argo CD. On existing clusters
previously using the `Microsoft.ArgoCD` AKS extension, remove that extension
before installing this Helm release to avoid running two Argo CD installations.
