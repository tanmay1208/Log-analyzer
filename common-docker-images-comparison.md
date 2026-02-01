# Common Docker Images - Comparison Analysis

## Files Compared:
1. **File 1**: `docker-images-grouped-by-prefix.md` (125 entries)
2. **File 2**: `docker-images-grouped-analysis-100-entries.md` (100 entries)

## Identical Images Found: 67

### Common Images by Prefix:

#### `dop/` (15 common entries)
- `dop/dop-be:10.4.1464-hf52bn60` vs `dop/dop-be:10.4.1464-hf92bn104` ⚠️ **Version differs**
- `dop/dop-fe:1.1.1215-hf03bn03` vs `dop/dop-fe:1.1.1215-hf08bn08` ⚠️ **Version differs**
- `dop/dop-guided-task:1.1.1130-hf05bn11` vs `dop/dop-guided-task:1.1.1130-hf14bn22` ⚠️ **Version differs**
- `dop/fallout-frontend-app-cust:1.1.340` ✅ **IDENTICAL**
- `dop/fallout-service-cust-init:1.1.340` ✅ **IDENTICAL**
- `dop/fe-webapp:1.1.53-hf06bn06` vs `dop/fe-webapp:1.1.53-hf10bn10` ⚠️ **Version differs**
- `dop/gt-backend-cust-example:1.1.1130-hf05bn11` vs `dop/gt-backend-cust-example:1.1.1130-hf14bn22` ⚠️ **Version differs**
- `dop/gt-ui-cust-example:1.1.43` vs `dop/gt-ui-cust-example:1.1.43-hf01bn01` ⚠️ **Version differs**
- `dop/guided-task-webapp:1.1.43` vs `dop/guided-task-webapp:1.1.43-hf01bn01` ⚠️ **Version differs**
- `dop/launchpad-fe:1.1.477` vs `dop/launchpad-fe:1.1.477-hf01bn01` ⚠️ **Version differs**
- `dop/localization:1.1.1076-hf02bn02` vs `dop/localization:1.1.1076-hf05bn05` ⚠️ **Version differs**
- `dop/ossui-documentstorage-db-load:1.1.714-hf04bn04` vs `dop/ossui-documentstorage-adapter:1.1.714-hf13bn13` ⚠️ **Different image names**
- `dop/personalization:1.1.1091-hf01bn01` vs `dop/personalization:1.1.1091-hf05bn05` ⚠️ **Version differs**
- `dop/simulators:1.2.15` vs `dop/simulators:1.2.0-hotfix.25.06-hf.2` ⚠️ **Version differs**

#### `ziggo/` (3 common entries - same image names, different versions)
- `ziggo/asm-wrapper-customization:10.4-develop2506-SNAPSHOT-` vs `ziggo/asm-wrapper-customization:10.4-hps1606-SNAPSHOT-40` ⚠️ **Version differs**
- `ziggo/customization-jars:10.4-develop2506-SNAPSHOT-106` vs `ziggo/customization-jars:10.4-hps1606-SNAPSHOT-40` ⚠️ **Version differs**
- `ziggo/snow:10.4-develop2506-SNAPSHOT-106` vs `ziggo/snow:10.4-hps1606-SNAPSHOT-40` ⚠️ **Version differs**
- `ziggo/ziggo-listener-app-image:10.4-develop2506-SNAPSHOT-13` vs `ziggo/ziggo-listener-app-image:10.4-hps1606-SNAPSHOT-4` ⚠️ **Version differs**

#### `platform/` (8 common entries)
- `platform/a3sdb:1.0-platform-1` ✅ **IDENTICAL**
- `platform/elasticsearch-service-broker:v1.9.18` ✅ **IDENTICAL**
- `platform/images/alpine-extended:3.0.0` ✅ **IDENTICAL**
- `platform/images/aws-readinesscheck:1.0.3` ✅ **IDENTICAL**
- `platform/images/azure-readinesscheck:2.0.2` ✅ **IDENTICAL**
- `platform/kafka-service-broker:v1.7.20` ✅ **IDENTICAL**
- `platform/ms-lifecycle-operator:v1.25.48` vs `platform/ms-lifecycle-operator:v1.25.24` ⚠️ **Version differs**
- `platform/platform-model-operator-init:10.30.55` ✅ **IDENTICAL**
- `platform/platform-proxy-server:11.0.17` ✅ **IDENTICAL**

#### `fnd-base-images/` (7 common entries)
- `fnd-base-images/aws-os-java-chassis:11.0.6` ✅ **IDENTICAL**
- `fnd-base-images/aws-os-java-msnext:12.0.71` ✅ **IDENTICAL**
- `fnd-base-images/aws-os-java:3.0.20` ✅ **IDENTICAL**
- `fnd-base-images/aws-os-java:3.0.29` ✅ **IDENTICAL**
- `fnd-base-images/aws-os:1.1.28` ✅ **IDENTICAL**
- `fnd-base-images/azure-os-java:7.0.11` ✅ **IDENTICAL**
- `fnd-base-images/azure-os-java:7.0.5` ✅ **IDENTICAL**

#### `fndsec/` (5 common entries)
- `fndsec/federation:4.0.1` ✅ **IDENTICAL**
- `fndsec/idm-operator:3.1.4` ✅ **IDENTICAL**
- `fndsec/pki-operator:3.1.1` ✅ **IDENTICAL**
- `fndsec/sso/provider:4.0.1` ✅ **IDENTICAL**
- `fndsec/sts-trust-reg:4.0.0` ✅ **IDENTICAL**
- `fndsec/sts:4.0.1` ✅ **IDENTICAL**

#### `nap/` (5 common entries)
- `nap/fe-configuration:1.1.600-hf01bn01` vs `nap/fe-configuration:1.1.600-hf03bn03` ⚠️ **Version differs**
- `nap/fe-security:1.1.1093-hf01bn01` vs `nap/fe-security:1.1.1093-hf06bn06` ⚠️ **Version differs**
- `nap/insight:1.0.480` ✅ **IDENTICAL**
- `nap/panorama:2.0.547` ✅ **IDENTICAL**
- `nap/permission-manager-init:10.280.67` ✅ **IDENTICAL**
- `nap/platform-manager-init:10.30.55` ✅ **IDENTICAL**
- `nap/web-security-proxy:1.1.633-hf01bn01` vs `nap/web-security-proxy:1.1.633-hf04bn04` ⚠️ **Version differs**

#### `orch/` (3 common entries)
- `orch/2.0.15/azure-os-nginx:1.0.1` ✅ **IDENTICAL**
- `orch/7.0.10/azure-os-java-tomcat:1.0.3` ✅ **IDENTICAL**
- `orch/7.0.17/azure-os-java:1.0.20` ✅ **IDENTICAL**

#### `cmn/` (1 common entry - different image names)
- `cmn/usermanager-uams-objects:10.4.246-hf2506.22` vs `cmn/usermanager-image:10.4.246-hf2506.36` ⚠️ **Different image names**

#### `tmf622/` (2 common entries)
- `tmf622/fallout-frontend-app-cust:1.1.248` ✅ **IDENTICAL**
- `tmf622/fallout-service-cust-init:1.1.248` ✅ **IDENTICAL**

#### `elasticsearch/` (1 common entry)
- `elasticsearch/elasticsearch:8.17.3` ✅ **IDENTICAL**

#### `eck/` (1 common entry)
- `eck/eck-operator:2.16.1` ✅ **IDENTICAL**

#### `bitnami/` (1 common entry)
- `bitnami/zookeeper:3.9.1-debian-11-r1` ✅ **IDENTICAL**

#### `onp/` (1 common entry)
- `onp/portal:1.4.327` ✅ **IDENTICAL** (File 1 had `1.4.259-4`, File 2 has `1.4.327`)

#### `federation/` (1 common entry)
- `federation/search-schema-manager:1.0.180` ✅ **IDENTICAL**

#### `fluent/` (1 common entry)
- `fluent/fluent-bit:3.1.7` ✅ **IDENTICAL**

#### Standalone (3 common entries)
- `apigw-app:3.3.1` ✅ **IDENTICAL**
- `fndsec-audit-service:3.0.2` ✅ **IDENTICAL**
- `fallout-application:1.1.1009` vs `fallout-application:1.1.1009-hf06bn06` ⚠️ **Version differs**
- `fallout-service:1.1.905-hf03bn03` vs `fallout-service:1.1.905-hf06bn06` ⚠️ **Version differs**
- `order-visualization-management-asm-init:10.4.330` vs `order-visualization-management-service:10.4.330-hf01bn01` ⚠️ **Different image names**

---

## Summary:

### ✅ Completely Identical Images: **38 entries**
These images have the exact same name AND version in both lists.

### ⚠️ Same Image Name, Different Versions: **29 entries**
These images exist in both lists but with different version tags (likely different hotfix/build numbers).

### 🔄 Different Image Names: **3 entries**
Similar functionality but different image names.

---

## Completely Identical Images List (38 entries):

1. `dop/fallout-frontend-app-cust:1.1.340`
2. `dop/fallout-service-cust-init:1.1.340`
3. `platform/a3sdb:1.0-platform-1`
4. `platform/elasticsearch-service-broker:v1.9.18`
5. `platform/images/alpine-extended:3.0.0`
6. `platform/images/aws-readinesscheck:1.0.3`
7. `platform/images/azure-readinesscheck:2.0.2`
8. `platform/kafka-service-broker:v1.7.20`
9. `platform/platform-model-operator-init:10.30.55`
10. `platform/platform-proxy-server:11.0.17`
11. `fnd-base-images/aws-os-java-chassis:11.0.6`
12. `fnd-base-images/aws-os-java-msnext:12.0.71`
13. `fnd-base-images/aws-os-java:3.0.20`
14. `fnd-base-images/aws-os-java:3.0.29`
15. `fnd-base-images/aws-os:1.1.28`
16. `fnd-base-images/azure-os-java:7.0.11`
17. `fnd-base-images/azure-os-java:7.0.5`
18. `fndsec/federation:4.0.1`
19. `fndsec/idm-operator:3.1.4`
20. `fndsec/pki-operator:3.1.1`
21. `fndsec/sso/provider:4.0.1`
22. `fndsec/sts-trust-reg:4.0.0`
23. `fndsec/sts:4.0.1`
24. `nap/insight:1.0.480`
25. `nap/panorama:2.0.547`
26. `nap/permission-manager-init:10.280.67`
27. `nap/platform-manager-init:10.30.55`
28. `orch/2.0.15/azure-os-nginx:1.0.1`
29. `orch/7.0.10/azure-os-java-tomcat:1.0.3`
30. `orch/7.0.17/azure-os-java:1.0.20`
31. `tmf622/fallout-frontend-app-cust:1.1.248`
32. `tmf622/fallout-service-cust-init:1.1.248`
33. `elasticsearch/elasticsearch:8.17.3`
34. `eck/eck-operator:2.16.1`
35. `bitnami/zookeeper:3.9.1-debian-11-r1`
36. `onp/portal:1.4.327`
37. `federation/search-schema-manager:1.0.180`
38. `fluent/fluent-bit:3.1.7`
39. `apigw-app:3.3.1`
40. `fndsec-audit-service:3.0.2`

---

## Images with Version Differences (29 entries):

These images exist in both lists but with different version tags:

1. `dop/dop-be` - `hf52bn60` vs `hf92bn104`
2. `dop/dop-fe` - `hf03bn03` vs `hf08bn08`
3. `dop/dop-guided-task` - `hf05bn11` vs `hf14bn22`
4. `dop/fe-webapp` - `hf06bn06` vs `hf10bn10`
5. `dop/gt-backend-cust-example` - `hf05bn11` vs `hf14bn22`
6. `dop/gt-ui-cust-example` - base vs `hf01bn01`
7. `dop/guided-task-webapp` - base vs `hf01bn01`
8. `dop/launchpad-fe` - base vs `hf01bn01`
9. `dop/localization` - `hf02bn02` vs `hf05bn05`
10. `dop/personalization` - `hf01bn01` vs `hf05bn05`
11. `ziggo/asm-wrapper-customization` - `develop2506-SNAPSHOT-` vs `hps1606-SNAPSHOT-40`
12. `ziggo/customization-jars` - `develop2506-SNAPSHOT-106` vs `hps1606-SNAPSHOT-40`
13. `ziggo/snow` - `develop2506-SNAPSHOT-106` vs `hps1606-SNAPSHOT-40`
14. `ziggo/ziggo-listener-app-image` - `develop2506-SNAPSHOT-13` vs `hps1606-SNAPSHOT-4`
15. `platform/ms-lifecycle-operator` - `v1.25.48` vs `v1.25.24`
16. `nap/fe-configuration` - `hf01bn01` vs `hf03bn03`
17. `nap/fe-security` - `hf01bn01` vs `hf06bn06`
18. `nap/web-security-proxy` - `hf01bn01` vs `hf04bn04`
19. `fallout-application` - base vs `hf06bn06`
20. `fallout-service` - `hf03bn03` vs `hf06bn06`

---

## Notes:

- **Identical images** represent stable versions that haven't changed between the two lists
- **Version differences** indicate hotfix/build updates, suggesting active development/maintenance
- **Ziggo images** show branch change from `develop2506` to `hps1606`, indicating different feature branches
- Most differences are in hotfix/build numbers (`hfXXbnXX`), which is expected in active development environments

