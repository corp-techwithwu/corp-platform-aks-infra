# Cilium business-unit isolation

After Terraform has created the business-unit namespaces, apply
`business-unit-isolation.yaml` to the cluster:

```powershell
kubectl apply -f k8s/cilium/business-unit-isolation.yaml
```

The cluster-wide policies deny both ingress and egress between eShop and supply
workloads, without restricting traffic to other namespaces. Terraform labels
each configured business-unit namespace with `business-unit=eshop` or
`business-unit=supply`; Cilium exposes these namespace labels to policy
selectors. Keep these labels on the namespaces for the policies to match.
