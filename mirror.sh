#!/bin/bash

# TODO: move to mirrors
echo Downloading charts from git repos
#./git-download.sh https://github.com/CrunchyData/postgres-operator-examples.git
#charts+=( git/postgres-operator-examples/helm/install/ )
./git-download.sh https://github.com/rchakode/kube-opex-analytics.git
./git-download.sh https://github.com/West-Coast-Devops/scheduled-scaler.git

echo Downloading 3rd-party repositories
./helm-mirror repo/ prometheus-community https://prometheus-community.github.io/helm-charts &
./helm-mirror repo/ autoscaler https://kubernetes.github.io/autoscaler &
./helm-mirror repo/ jetstack https://charts.jetstack.io &
./helm-mirror repo/ velero https://vmware-tanzu.github.io/helm-charts &
./helm-mirror repo/ ingress-nginx https://kubernetes.github.io/ingress-nginx &
./helm-mirror repo/ grafana https://grafana.github.io/helm-charts &
./helm-mirror repo/ elastic https://helm.elastic.co &
./helm-mirror repo/ harbor https://helm.goharbor.io &
./helm-mirror repo/ prometheus-msteams https://prometheus-msteams.github.io/prometheus-msteams/ &
./helm-mirror repo/ ot-helm https://ot-container-kit.github.io/helm-charts/ &
./helm-mirror repo/ postfinance https://postfinance.github.io/kubelet-csr-approver/ &

wait

echo Downloading from OCI registries
helm registry logout public.ecr.aws 2>/dev/null || true
mkdir -p repo/karpenter
for version in 0.35.{0..2} 0.35.{4..11} 0.36.{0..8} 0.37.{0..7} 1.0.9 1.5.0 1.6.{0..3} 1.7.{0..1} 1.8.{0..2} 1.9.{1..4} 1.14.4 ; do
  if ! [ -s repo/karpenter/karpenter-${version}.tgz ]; then
    helm fetch oci://public.ecr.aws/karpenter/karpenter --version $version --destination repo/karpenter
  fi
  if ! [ -s repo/karpenter/karpenter-crd-${version}.tgz ]; then
    helm fetch oci://public.ecr.aws/karpenter/karpenter-crd --version $version --destination repo/karpenter
  fi
done
helm repo index repo/karpenter
