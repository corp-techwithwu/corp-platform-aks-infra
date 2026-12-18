# Argo CD

Install Argo CD with the pinned upstream Helm chart:

```powershell
helm plugin install https://github.com/databus23/helm-diff --version v3.9.12
helmfile -f k8s/helmfile.yaml -e dev apply
```

Use `-e prod` for production. The Helmfile dependency order creates the
business-unit namespaces, installs Argo CD, then applies the Cilium isolation
policies. Argo CD can also be installed from this directory with:

```powershell
helmfile -f k8s/argocd/helmfile.yaml apply
```

`helmfile diff` requires the Helm Diff plugin and shows the changes
before applying them. After installation, apply the Argo CD project and
application:

```powershell
kubectl apply -k k8s/argocd
```

The application reads `apps/corp-bu-supply` from this repository. The repository
URL is its Git clone URL; the directory is configured separately as the
Application's `spec.source.path`. The raw application manifests target the `argocd` namespace and the dev supply
namespace; the Kustomize configuration changes the supply destination to
`corp-bu-supply-prod`.
The target directory is not present in this repository yet; add the supply
workload manifests there before syncing the Application.

Terraform provisions AKS but does not install Argo CD. On existing clusters
previously using the `Microsoft.ArgoCD` AKS extension, remove that extension
before installing this Helm release to avoid running two Argo CD installations.

The `Kubernetes Test & Deploy` GitHub Actions workflow validates pull requests
that change `k8s/**`, shows a live Helm diff for trusted same-repository pull
requests, and diffs again immediately before deploying changes merged to `main`
to the prod AKS cluster. Forked pull requests still run static validation but
skip the live diff because they do not have Azure credentials. Terraform must
provision the AKS cluster before the workflow runs; Helmfile creates the
workload namespaces as the first release.
