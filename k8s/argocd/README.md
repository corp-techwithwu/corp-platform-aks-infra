# Argo CD

Install Argo CD with the pinned upstream Helm chart:

```powershell
helm plugin install https://github.com/databus23/helm-diff --version v3.9.12
helmfile -f k8s/helmfile.yaml -e dev apply
```

Use `-e prod` for production. The Helmfile dependency order creates the
business-unit namespaces, installs Argo CD, applies the Argo CD project and
environment-specific Applications, then applies the Cilium isolation policies.
The dev environment creates namespaces and Applications for both `dev` and
`qa`; production creates only the `prod` namespace and Application.

Application repository-to-namespace mappings are defined in
`k8s/argocd/config-values.yaml`. Each entry sets `repoURL`,
`destinationNamespace`, and the matching AppProject. Environment-specific
destinations are selected from `values-dev.yaml` (`dev` and `qa`) or
`values-prod.yaml` (`prod`). For example:

```yaml
applications:
  - name: corp-bu-supply
    project: corp-bu-supply
    repoURL: https://github.com/corp-techwithwu/corp-bu-supply-app.git
    destinationNamespace: corp-bu-supply
```

Each generated Application reads the path configured in its `spec.source.path`
from its mapped repository. Add workload manifests to that repository path
before syncing the Application.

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
