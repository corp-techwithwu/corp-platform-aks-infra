# Cilium business-unit isolation

After creating the business-unit namespaces outside Terraform, label them and
apply `business-unit-isolation.yaml` to the cluster:

```powershell
kubectl label namespace corp-bu-eshop-dev business-unit=eshop --overwrite
kubectl label namespace corp-bu-supply-dev business-unit=supply --overwrite
kubectl apply -f k8s/cilium/business-unit-isolation.yaml
```

The cluster-wide policies deny both ingress and egress between eShop and supply
workloads, without restricting traffic to other namespaces. Replace the `-dev`
namespace suffix with `-prod` for production. Cilium exposes these namespace
labels to policy selectors, so keep them on the namespaces for policies to
match.
