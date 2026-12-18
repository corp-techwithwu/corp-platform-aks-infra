# Cilium business-unit isolation

From the repository root, select the matching AKS context and apply the
Kubernetes Helmfile:

```powershell
helmfile -f k8s/helmfile.yaml -e dev apply
```

Use `-e prod` for production. Helmfile dependencies enforce this order:
business-unit namespaces first, Argo CD second, and Cilium isolation policies
last. The namespace chart applies the `business-unit` labels required by the
policies and keeps namespaces on uninstall to avoid accidentally deleting
workloads with the Helm release.

The cluster-wide policies deny both ingress and egress between eShop and supply
workloads, without restricting traffic to other namespaces. Replace the `-dev`
namespace suffix with `-prod` for production. Cilium exposes these namespace
labels to policy selectors, so keep them on the namespaces for policies to
match.
