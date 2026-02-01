# Identical Docker Images - Final List

## Files Compared:
1. **File 1**: `docker-images-grouped-by-prefix.md` (125 entries)
2. **File 2**: `docker-images-grouped-analysis-100-entries.md` (100 entries)

## Completely Identical Images: 40 entries

These images have the **exact same name AND version** in both lists:

### Platform Images (9 entries)
1. `platform/a3sdb:1.0-platform-1`
2. `platform/elasticsearch-service-broker:v1.9.18`
3. `platform/images/alpine-extended:3.0.0`
4. `platform/images/aws-readinesscheck:1.0.3`
5. `platform/images/azure-readinesscheck:2.0.2`
6. `platform/kafka-service-broker:v1.7.20`
7. `platform/platform-model-operator-init:10.30.55`
8. `platform/platform-proxy-server:11.0.17`

### DOP Application Images (2 entries)
9. `dop/fallout-frontend-app-cust:1.1.340`
10. `dop/fallout-service-cust-init:1.1.340`

### Foundation Base Images (7 entries)
11. `fnd-base-images/aws-os-java-chassis:11.0.6`
12. `fnd-base-images/aws-os-java-msnext:12.0.71`
13. `fnd-base-images/aws-os-java:3.0.20`
14. `fnd-base-images/aws-os-java:3.0.29`
15. `fnd-base-images/aws-os:1.1.28`
16. `fnd-base-images/azure-os-java:7.0.11`
17. `fnd-base-images/azure-os-java:7.0.5`

### Security Images (6 entries)
18. `fndsec/federation:4.0.1`
19. `fndsec/idm-operator:3.1.4`
20. `fndsec/pki-operator:3.1.1`
21. `fndsec/sso/provider:4.0.1`
22. `fndsec/sts-trust-reg:4.0.0`
23. `fndsec/sts:4.0.1`

### NAP Portal Images (4 entries)
24. `nap/insight:1.0.480`
25. `nap/panorama:2.0.547`
26. `nap/permission-manager-init:10.280.67`
27. `nap/platform-manager-init:10.30.55`

### Orchestration Images (3 entries)
28. `orch/2.0.15/azure-os-nginx:1.0.1`
29. `orch/7.0.10/azure-os-java-tomcat:1.0.3`
30. `orch/7.0.17/azure-os-java:1.0.20`

### TMF622 Images (2 entries)
31. `tmf622/fallout-frontend-app-cust:1.1.248`
32. `tmf622/fallout-service-cust-init:1.1.248`

### Search & Monitoring (3 entries)
33. `elasticsearch/elasticsearch:8.17.3`
34. `eck/eck-operator:2.16.1`
35. `federation/search-schema-manager:1.0.180`

### Other Infrastructure (3 entries)
36. `bitnami/zookeeper:3.9.1-debian-11-r1`
37. `fluent/fluent-bit:3.1.7`
38. `onp/portal:1.4.327`

### Standalone Images (2 entries)
39. `apigw-app:3.3.1`
40. `fndsec-audit-service:3.0.2`

---

## Summary by Category:

- **Platform Services**: 9 images
- **Foundation Base Images**: 7 images
- **Security Services**: 6 images
- **DOP Applications**: 2 images
- **NAP Portal**: 4 images
- **Orchestration**: 3 images
- **TMF622**: 2 images
- **Search & Monitoring**: 3 images
- **Infrastructure**: 3 images
- **Standalone**: 2 images

**Total: 40 identical images**

---

## Notes:

- These 40 images represent **stable versions** that haven't changed between the two lists
- Most differences in the other images are due to hotfix/build number updates (`hfXXbnXX`)
- Ziggo custom images show branch changes from `develop2506` to `hps1606`, indicating different feature branches
- Platform and base images tend to be more stable, while application images (`dop/`, `ziggo/`) show more version variations

