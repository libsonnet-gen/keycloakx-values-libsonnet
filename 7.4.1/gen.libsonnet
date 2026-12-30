{
  autoscaling: {
    // Transforms each element using the function f.
    mapMetrics(f): { autoscaling+: { metrics: std.map(f, super.metrics) } },
    withBehavior(behavior): { autoscaling+: { behavior: behavior } },
    // **Note:** This function merges passed data with existing values
    withBehaviorMixin(behavior): { autoscaling+: { behavior+: behavior } },
    withEnabled(enabled): { autoscaling+: { enabled: enabled } },
    withLabels(labels): { autoscaling+: { labels: labels } },
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { autoscaling+: { labels+: labels } },
    withMaxReplicas(maxReplicas): { autoscaling+: { maxReplicas: maxReplicas } },
    withMetrics(metrics): { autoscaling+: { metrics: if std.isArray(v=metrics) then metrics else [metrics] } },
    // **Note:** This function appends passed data to existing values
    withMetricsMixin(metrics): { autoscaling+: { metrics+: if std.isArray(v=metrics) then metrics else [metrics] } },
    withMinReplicas(minReplicas): { autoscaling+: { minReplicas: minReplicas } },
  },
  cache: {
    withStack(stack): { cache+: { stack: stack } },
  },
  database: {
    withDatabase(database): { database+: { database: database } },
    withExistingSecret(existingSecret): { database+: { existingSecret: existingSecret } },
    withHostname(hostname): { database+: { hostname: hostname } },
    withPassword(password): { database+: { password: password } },
    withPort(port): { database+: { port: port } },
    withUsername(username): { database+: { username: username } },
    withVendor(vendor): { database+: { vendor: vendor } },
  },
  dbchecker: {
    image: {
      withDigest(digest): { dbchecker+: { image+: { digest: digest } } },
      withPullPolicy(pullPolicy): { dbchecker+: { image+: { pullPolicy: pullPolicy } } },
      withRepository(repository): { dbchecker+: { image+: { repository: repository } } },
      withTag(tag): { dbchecker+: { image+: { tag: tag } } },
    },
    resources: {
      limits: {
        withCpu(cpu): { dbchecker+: { resources+: { limits+: { cpu: cpu } } } },
        withMemory(memory): { dbchecker+: { resources+: { limits+: { memory: memory } } } },
      },
      requests: {
        withCpu(cpu): { dbchecker+: { resources+: { requests+: { cpu: cpu } } } },
        withMemory(memory): { dbchecker+: { resources+: { requests+: { memory: memory } } } },
      },
      withLimits(limits): { dbchecker+: { resources+: { limits: limits } } },
      // **Note:** This function merges passed data with existing values
      withLimitsMixin(limits): { dbchecker+: { resources+: { limits+: limits } } },
      withRequests(requests): { dbchecker+: { resources+: { requests: requests } } },
      // **Note:** This function merges passed data with existing values
      withRequestsMixin(requests): { dbchecker+: { resources+: { requests+: requests } } },
    },
    withEnabled(enabled): { dbchecker+: { enabled: enabled } },
    withImage(image): { dbchecker+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { dbchecker+: { image+: image } },
    withResources(resources): { dbchecker+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { dbchecker+: { resources+: resources } },
    withSecurityContext(securityContext): { dbchecker+: { securityContext: securityContext } },
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { dbchecker+: { securityContext+: securityContext } },
  },
  health: {
    withEnabled(enabled): { health+: { enabled: enabled } },
  },
  http: {
    withInternalPort(internalPort): { http+: { internalPort: internalPort } },
    withInternalScheme(internalScheme): { http+: { internalScheme: internalScheme } },
    withManagementRelativePath(managementRelativePath): { http+: { managementRelativePath: managementRelativePath } },
    withRelativePath(relativePath): { http+: { relativePath: relativePath } },
  },
  httpRoute: {
    console: {
      // Transforms each element using the function f.
      mapHostnames(f): { httpRoute+: { console+: { hostnames: std.map(f, super.hostnames) } } },
      // Transforms each element using the function f.
      mapParentRefs(f): { httpRoute+: { console+: { parentRefs: std.map(f, super.parentRefs) } } },
      // Transforms the element whose `name` matches using transformFunc.
      mapParentRefsByName(name, transformFunc): { httpRoute+: { console+: { parentRefs: [if c.name == name then transformFunc(c) else c for c in super.parentRefs] } } },
      // Transforms each element using the function f.
      mapRules(f): { httpRoute+: { console+: { rules: std.map(f, super.rules) } } },
      // Helpers to construct a single item of `parentRefs`.
      parentRefs: {
        withName(name): { name: name },
        withSectionName(sectionName): { sectionName: sectionName },
      },
      // Helpers to construct a single item of `rules`.
      rules: {
        // Transforms each element using the function f.
        mapFilters(f): { filters: std.map(f, super.filters) },
        // Transforms each element using the function f.
        mapMatches(f): { matches: std.map(f, super.matches) },
        // Helpers to construct a single item of `matches`.
        matches: {
          withPath(path): { path: path },
          // **Note:** This function merges passed data with existing values
          withPathMixin(path): { path+: path },
        },
        withFilters(filters): { filters: if std.isArray(v=filters) then filters else [filters] },
        // **Note:** This function appends passed data to existing values
        withFiltersMixin(filters): { filters+: if std.isArray(v=filters) then filters else [filters] },
        withMatches(matches): { matches: if std.isArray(v=matches) then matches else [matches] },
        // **Note:** This function appends passed data to existing values
        withMatchesMixin(matches): { matches+: if std.isArray(v=matches) then matches else [matches] },
      },
      withAnnotations(annotations): { httpRoute+: { console+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { httpRoute+: { console+: { annotations+: annotations } } },
      withEnabled(enabled): { httpRoute+: { console+: { enabled: enabled } } },
      withHostnames(hostnames): { httpRoute+: { console+: { hostnames: if std.isArray(v=hostnames) then hostnames else [hostnames] } } },
      // **Note:** This function appends passed data to existing values
      withHostnamesMixin(hostnames): { httpRoute+: { console+: { hostnames+: if std.isArray(v=hostnames) then hostnames else [hostnames] } } },
      withLabels(labels): { httpRoute+: { console+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { httpRoute+: { console+: { labels+: labels } } },
      withParentRefs(parentRefs): { httpRoute+: { console+: { parentRefs: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } },
      // **Note:** This function appends passed data to existing values
      withParentRefsMixin(parentRefs): { httpRoute+: { console+: { parentRefs+: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } },
      withRules(rules): { httpRoute+: { console+: { rules: if std.isArray(v=rules) then rules else [rules] } } },
      // **Note:** This function appends passed data to existing values
      withRulesMixin(rules): { httpRoute+: { console+: { rules+: if std.isArray(v=rules) then rules else [rules] } } },
    },
    listenerSet: {
      // Transforms each element using the function f.
      mapListeners(f): { httpRoute+: { listenerSet+: { listeners: std.map(f, super.listeners) } } },
      parentRef: {
        withName(name): { httpRoute+: { listenerSet+: { parentRef+: { name: name } } } },
        withNamespace(namespace): { httpRoute+: { listenerSet+: { parentRef+: { namespace: namespace } } } },
      },
      withAnnotations(annotations): { httpRoute+: { listenerSet+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { httpRoute+: { listenerSet+: { annotations+: annotations } } },
      withEnabled(enabled): { httpRoute+: { listenerSet+: { enabled: enabled } } },
      withLabels(labels): { httpRoute+: { listenerSet+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { httpRoute+: { listenerSet+: { labels+: labels } } },
      withListeners(listeners): { httpRoute+: { listenerSet+: { listeners: if std.isArray(v=listeners) then listeners else [listeners] } } },
      // **Note:** This function appends passed data to existing values
      withListenersMixin(listeners): { httpRoute+: { listenerSet+: { listeners+: if std.isArray(v=listeners) then listeners else [listeners] } } },
      withParentRef(parentRef): { httpRoute+: { listenerSet+: { parentRef: parentRef } } },
      // **Note:** This function merges passed data with existing values
      withParentRefMixin(parentRef): { httpRoute+: { listenerSet+: { parentRef+: parentRef } } },
    },
    // Transforms each element using the function f.
    mapHostnames(f): { httpRoute+: { hostnames: std.map(f, super.hostnames) } },
    // Transforms each element using the function f.
    mapParentRefs(f): { httpRoute+: { parentRefs: std.map(f, super.parentRefs) } },
    // Transforms the element whose `name` matches using transformFunc.
    mapParentRefsByName(name, transformFunc): { httpRoute+: { parentRefs: [if c.name == name then transformFunc(c) else c for c in super.parentRefs] } },
    // Transforms each element using the function f.
    mapRules(f): { httpRoute+: { rules: std.map(f, super.rules) } },
    // Helpers to construct a single item of `parentRefs`.
    parentRefs: {
      withName(name): { name: name },
      withSectionName(sectionName): { sectionName: sectionName },
    },
    // Helpers to construct a single item of `rules`.
    rules: {
      // Transforms each element using the function f.
      mapFilters(f): { filters: std.map(f, super.filters) },
      // Transforms each element using the function f.
      mapMatches(f): { matches: std.map(f, super.matches) },
      // Helpers to construct a single item of `matches`.
      matches: {
        withPath(path): { path: path },
        // **Note:** This function merges passed data with existing values
        withPathMixin(path): { path+: path },
      },
      withFilters(filters): { filters: if std.isArray(v=filters) then filters else [filters] },
      // **Note:** This function appends passed data to existing values
      withFiltersMixin(filters): { filters+: if std.isArray(v=filters) then filters else [filters] },
      withMatches(matches): { matches: if std.isArray(v=matches) then matches else [matches] },
      // **Note:** This function appends passed data to existing values
      withMatchesMixin(matches): { matches+: if std.isArray(v=matches) then matches else [matches] },
    },
    withAnnotations(annotations): { httpRoute+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { httpRoute+: { annotations+: annotations } },
    withConsole(console): { httpRoute+: { console: console } },
    // **Note:** This function merges passed data with existing values
    withConsoleMixin(console): { httpRoute+: { console+: console } },
    withEnabled(enabled): { httpRoute+: { enabled: enabled } },
    withHostnames(hostnames): { httpRoute+: { hostnames: if std.isArray(v=hostnames) then hostnames else [hostnames] } },
    // **Note:** This function appends passed data to existing values
    withHostnamesMixin(hostnames): { httpRoute+: { hostnames+: if std.isArray(v=hostnames) then hostnames else [hostnames] } },
    withLabels(labels): { httpRoute+: { labels: labels } },
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { httpRoute+: { labels+: labels } },
    withListenerSet(listenerSet): { httpRoute+: { listenerSet: listenerSet } },
    // **Note:** This function merges passed data with existing values
    withListenerSetMixin(listenerSet): { httpRoute+: { listenerSet+: listenerSet } },
    withParentRefs(parentRefs): { httpRoute+: { parentRefs: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } },
    // **Note:** This function appends passed data to existing values
    withParentRefsMixin(parentRefs): { httpRoute+: { parentRefs+: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } },
    withRules(rules): { httpRoute+: { rules: if std.isArray(v=rules) then rules else [rules] } },
    // **Note:** This function appends passed data to existing values
    withRulesMixin(rules): { httpRoute+: { rules+: if std.isArray(v=rules) then rules else [rules] } },
    withServicePort(servicePort): { httpRoute+: { servicePort: servicePort } },
  },
  image: {
    withDigest(digest): { image+: { digest: digest } },
    withPullPolicy(pullPolicy): { image+: { pullPolicy: pullPolicy } },
    withRepository(repository): { image+: { repository: repository } },
    withTag(tag): { image+: { tag: tag } },
  },
  // Helpers to construct a single item of `imagePullSecrets`.
  imagePullSecrets: {
    withName(name): { name: name },
  },
  ingress: {
    // Transforms each element using the function f.
    mapRules(f): { ingress+: { rules: std.map(f, super.rules) } },
    // Transforms each element using the function f.
    mapTls(f): { ingress+: { tls: std.map(f, super.tls) } },
    // Helpers to construct a single item of `rules`.
    rules: {
      // Transforms each element using the function f.
      mapPaths(f): { paths: std.map(f, super.paths) },
      // Helpers to construct a single item of `paths`.
      paths: {
        withPath(path): { path: path },
        withPathType(pathType): { pathType: pathType },
      },
      withHost(host): { host: host },
      withPaths(paths): { paths: if std.isArray(v=paths) then paths else [paths] },
      // **Note:** This function appends passed data to existing values
      withPathsMixin(paths): { paths+: if std.isArray(v=paths) then paths else [paths] },
    },
    // Helpers to construct a single item of `tls`.
    tls: {
      // Transforms each element using the function f.
      mapHosts(f): { hosts: std.map(f, super.hosts) },
      withHosts(hosts): { hosts: if std.isArray(v=hosts) then hosts else [hosts] },
      // **Note:** This function appends passed data to existing values
      withHostsMixin(hosts): { hosts+: if std.isArray(v=hosts) then hosts else [hosts] },
    },
    withAnnotations(annotations): { ingress+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { ingress+: { annotations+: annotations } },
    withEnabled(enabled): { ingress+: { enabled: enabled } },
    withLabels(labels): { ingress+: { labels: labels } },
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { ingress+: { labels+: labels } },
    withRules(rules): { ingress+: { rules: if std.isArray(v=rules) then rules else [rules] } },
    // **Note:** This function appends passed data to existing values
    withRulesMixin(rules): { ingress+: { rules+: if std.isArray(v=rules) then rules else [rules] } },
    withServicePort(servicePort): { ingress+: { servicePort: servicePort } },
    withTls(tls): { ingress+: { tls: if std.isArray(v=tls) then tls else [tls] } },
    // **Note:** This function appends passed data to existing values
    withTlsMixin(tls): { ingress+: { tls+: if std.isArray(v=tls) then tls else [tls] } },
  },
  // Transforms each element using the function f.
  mapArgs(f): { args: std.map(f, super.args) },
  // Transforms each element using the function f.
  mapCommand(f): { command: std.map(f, super.command) },
  // Transforms each element using the function f.
  mapExtraContainers(f): { extraContainers: std.map(f, super.extraContainers) },
  // Transforms each element using the function f.
  mapExtraEnv(f): { extraEnv: std.map(f, super.extraEnv) },
  // Transforms each element using the function f.
  mapExtraEnvFrom(f): { extraEnvFrom: std.map(f, super.extraEnvFrom) },
  // Transforms each element using the function f.
  mapExtraInitContainers(f): { extraInitContainers: std.map(f, super.extraInitContainers) },
  // Transforms each element using the function f.
  mapExtraPorts(f): { extraPorts: std.map(f, super.extraPorts) },
  // Transforms each element using the function f.
  mapExtraVolumeMounts(f): { extraVolumeMounts: std.map(f, super.extraVolumeMounts) },
  // Transforms each element using the function f.
  mapExtraVolumes(f): { extraVolumes: std.map(f, super.extraVolumes) },
  // Transforms each element using the function f.
  mapHostAliases(f): { hostAliases: std.map(f, super.hostAliases) },
  // Transforms each element using the function f.
  mapImagePullSecrets(f): { imagePullSecrets: std.map(f, super.imagePullSecrets) },
  // Transforms the element whose `name` matches using transformFunc.
  mapImagePullSecretsByName(name, transformFunc): { imagePullSecrets: [if c.name == name then transformFunc(c) else c for c in super.imagePullSecrets] },
  // Transforms each element using the function f.
  mapTolerations(f): { tolerations: std.map(f, super.tolerations) },
  metrics: {
    withEnabled(enabled): { metrics+: { enabled: enabled } },
  },
  proxy: {
    withEnabled(enabled): { proxy+: { enabled: enabled } },
    withMode(mode): { proxy+: { mode: mode } },
  },
  rbac: {
    // Transforms each element using the function f.
    mapRules(f): { rbac+: { rules: std.map(f, super.rules) } },
    withCreate(create): { rbac+: { create: create } },
    withRules(rules): { rbac+: { rules: if std.isArray(v=rules) then rules else [rules] } },
    // **Note:** This function appends passed data to existing values
    withRulesMixin(rules): { rbac+: { rules+: if std.isArray(v=rules) then rules else [rules] } },
  },
  route: {
    withAnnotations(annotations): { route+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { route+: { annotations+: annotations } },
    withEnabled(enabled): { route+: { enabled: enabled } },
    withHost(host): { route+: { host: host } },
    withLabels(labels): { route+: { labels: labels } },
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { route+: { labels+: labels } },
    withPath(path): { route+: { path: path } },
    withTls(tls): { route+: { tls: tls } },
    // **Note:** This function merges passed data with existing values
    withTlsMixin(tls): { route+: { tls+: tls } },
  },
  service: {
    // Transforms each element using the function f.
    mapExtraPorts(f): { service+: { extraPorts: std.map(f, super.extraPorts) } },
    // Transforms each element using the function f.
    mapLoadBalancerSourceRanges(f): { service+: { loadBalancerSourceRanges: std.map(f, super.loadBalancerSourceRanges) } },
    withAnnotations(annotations): { service+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { service+: { annotations+: annotations } },
    withExtraPorts(extraPorts): { service+: { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } },
    // **Note:** This function appends passed data to existing values
    withExtraPortsMixin(extraPorts): { service+: { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } },
    withHttpNodePort(httpNodePort): { service+: { httpNodePort: httpNodePort } },
    withHttpPort(httpPort): { service+: { httpPort: httpPort } },
    withHttpsNodePort(httpsNodePort): { service+: { httpsNodePort: httpsNodePort } },
    withHttpsPort(httpsPort): { service+: { httpsPort: httpsPort } },
    withInternalTrafficPolicy(internalTrafficPolicy): { service+: { internalTrafficPolicy: internalTrafficPolicy } },
    withLabels(labels): { service+: { labels: labels } },
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { service+: { labels+: labels } },
    withLoadBalancerIP(loadBalancerIP): { service+: { loadBalancerIP: loadBalancerIP } },
    withLoadBalancerSourceRanges(loadBalancerSourceRanges): { service+: { loadBalancerSourceRanges: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } },
    // **Note:** This function appends passed data to existing values
    withLoadBalancerSourceRangesMixin(loadBalancerSourceRanges): { service+: { loadBalancerSourceRanges+: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } },
    withNodePort(nodePort): { service+: { nodePort: nodePort } },
    withSessionAffinity(sessionAffinity): { service+: { sessionAffinity: sessionAffinity } },
    withSessionAffinityConfig(sessionAffinityConfig): { service+: { sessionAffinityConfig: sessionAffinityConfig } },
    // **Note:** This function merges passed data with existing values
    withSessionAffinityConfigMixin(sessionAffinityConfig): { service+: { sessionAffinityConfig+: sessionAffinityConfig } },
    withType(type): { service+: { type: type } },
  },
  serviceAccount: {
    // Helpers to construct a single item of `imagePullSecrets`.
    imagePullSecrets: {
      withName(name): { name: name },
    },
    // Transforms each element using the function f.
    mapImagePullSecrets(f): { serviceAccount+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } },
    // Transforms the element whose `name` matches using transformFunc.
    mapImagePullSecretsByName(name, transformFunc): { serviceAccount+: { imagePullSecrets: [if c.name == name then transformFunc(c) else c for c in super.imagePullSecrets] } },
    withAllowReadPods(allowReadPods): { serviceAccount+: { allowReadPods: allowReadPods } },
    withAnnotations(annotations): { serviceAccount+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { serviceAccount+: { annotations+: annotations } },
    withAutomountServiceAccountToken(automountServiceAccountToken): { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } },
    withCreate(create): { serviceAccount+: { create: create } },
    withImagePullSecrets(imagePullSecrets): { serviceAccount+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // **Note:** This function appends passed data to existing values
    withImagePullSecretsMixin(imagePullSecrets): { serviceAccount+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    withLabels(labels): { serviceAccount+: { labels: labels } },
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { serviceAccount+: { labels+: labels } },
    withName(name): { serviceAccount+: { name: name } },
  },
  serviceHeadless: {
    // Transforms each element using the function f.
    mapExtraPorts(f): { serviceHeadless+: { extraPorts: std.map(f, super.extraPorts) } },
    withAnnotations(annotations): { serviceHeadless+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { serviceHeadless+: { annotations+: annotations } },
    withExtraPorts(extraPorts): { serviceHeadless+: { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } },
    // **Note:** This function appends passed data to existing values
    withExtraPortsMixin(extraPorts): { serviceHeadless+: { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } },
    withLabels(labels): { serviceHeadless+: { labels: labels } },
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { serviceHeadless+: { labels+: labels } },
  },
  test: {
    image: {
      withDigest(digest): { test+: { image+: { digest: digest } } },
      withPullPolicy(pullPolicy): { test+: { image+: { pullPolicy: pullPolicy } } },
      withRepository(repository): { test+: { image+: { repository: repository } } },
      withTag(tag): { test+: { image+: { tag: tag } } },
    },
    withEnabled(enabled): { test+: { enabled: enabled } },
    withImage(image): { test+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { test+: { image+: image } },
    withPodSecurityContext(podSecurityContext): { test+: { podSecurityContext: podSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withPodSecurityContextMixin(podSecurityContext): { test+: { podSecurityContext+: podSecurityContext } },
    withSecurityContext(securityContext): { test+: { securityContext: securityContext } },
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { test+: { securityContext+: securityContext } },
  },
  withAffinity(affinity): { affinity: affinity },
  withArgs(args): { args: if std.isArray(v=args) then args else [args] },
  // **Note:** This function appends passed data to existing values
  withArgsMixin(args): { args+: if std.isArray(v=args) then args else [args] },
  withAutoscaling(autoscaling): { autoscaling: autoscaling },
  // **Note:** This function merges passed data with existing values
  withAutoscalingMixin(autoscaling): { autoscaling+: autoscaling },
  withCache(cache): { cache: cache },
  // **Note:** This function merges passed data with existing values
  withCacheMixin(cache): { cache+: cache },
  withClusterDomain(clusterDomain): { clusterDomain: clusterDomain },
  withCommand(command): { command: if std.isArray(v=command) then command else [command] },
  // **Note:** This function appends passed data to existing values
  withCommandMixin(command): { command+: if std.isArray(v=command) then command else [command] },
  withCommonLabels(commonLabels): { commonLabels: commonLabels },
  // **Note:** This function merges passed data with existing values
  withCommonLabelsMixin(commonLabels): { commonLabels+: commonLabels },
  withDatabase(database): { database: database },
  // **Note:** This function merges passed data with existing values
  withDatabaseMixin(database): { database+: database },
  withDbchecker(dbchecker): { dbchecker: dbchecker },
  // **Note:** This function merges passed data with existing values
  withDbcheckerMixin(dbchecker): { dbchecker+: dbchecker },
  withEnableServiceLinks(enableServiceLinks): { enableServiceLinks: enableServiceLinks },
  withExtraContainers(extraContainers): { extraContainers: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] },
  // **Note:** This function appends passed data to existing values
  withExtraContainersMixin(extraContainers): { extraContainers+: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] },
  withExtraEnv(extraEnv): { extraEnv: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] },
  withExtraEnvFrom(extraEnvFrom): { extraEnvFrom: if std.isArray(v=extraEnvFrom) then extraEnvFrom else [extraEnvFrom] },
  // **Note:** This function appends passed data to existing values
  withExtraEnvFromMixin(extraEnvFrom): { extraEnvFrom+: if std.isArray(v=extraEnvFrom) then extraEnvFrom else [extraEnvFrom] },
  // **Note:** This function appends passed data to existing values
  withExtraEnvMixin(extraEnv): { extraEnv+: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] },
  withExtraInitContainers(extraInitContainers): { extraInitContainers: if std.isArray(v=extraInitContainers) then extraInitContainers else [extraInitContainers] },
  // **Note:** This function appends passed data to existing values
  withExtraInitContainersMixin(extraInitContainers): { extraInitContainers+: if std.isArray(v=extraInitContainers) then extraInitContainers else [extraInitContainers] },
  withExtraPorts(extraPorts): { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] },
  // **Note:** This function appends passed data to existing values
  withExtraPortsMixin(extraPorts): { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] },
  withExtraServiceMonitor(extraServiceMonitor): { extraServiceMonitor: extraServiceMonitor },
  // **Note:** This function merges passed data with existing values
  withExtraServiceMonitorMixin(extraServiceMonitor): { extraServiceMonitor+: extraServiceMonitor },
  withExtraVolumeMounts(extraVolumeMounts): { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] },
  // **Note:** This function appends passed data to existing values
  withExtraVolumeMountsMixin(extraVolumeMounts): { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] },
  withExtraVolumes(extraVolumes): { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] },
  // **Note:** This function appends passed data to existing values
  withExtraVolumesMixin(extraVolumes): { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] },
  withFullnameOverride(fullnameOverride): { fullnameOverride: fullnameOverride },
  withHealth(health): { health: health },
  // **Note:** This function merges passed data with existing values
  withHealthMixin(health): { health+: health },
  withHostAliases(hostAliases): { hostAliases: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] },
  // **Note:** This function appends passed data to existing values
  withHostAliasesMixin(hostAliases): { hostAliases+: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] },
  withHttp(http): { http: http },
  // **Note:** This function merges passed data with existing values
  withHttpMixin(http): { http+: http },
  withHttpRoute(httpRoute): { httpRoute: httpRoute },
  // **Note:** This function merges passed data with existing values
  withHttpRouteMixin(httpRoute): { httpRoute+: httpRoute },
  withImage(image): { image: image },
  // **Note:** This function merges passed data with existing values
  withImageMixin(image): { image+: image },
  withImagePullSecrets(imagePullSecrets): { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] },
  // **Note:** This function appends passed data to existing values
  withImagePullSecretsMixin(imagePullSecrets): { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] },
  withIngress(ingress): { ingress: ingress },
  // **Note:** This function merges passed data with existing values
  withIngressMixin(ingress): { ingress+: ingress },
  withLifecycleHooks(lifecycleHooks): { lifecycleHooks: lifecycleHooks },
  withLivenessProbe(livenessProbe): { livenessProbe: livenessProbe },
  withMetrics(metrics): { metrics: metrics },
  // **Note:** This function merges passed data with existing values
  withMetricsMixin(metrics): { metrics+: metrics },
  withNameOverride(nameOverride): { nameOverride: nameOverride },
  withNamespaceOverride(namespaceOverride): { namespaceOverride: namespaceOverride },
  withNodeSelector(nodeSelector): { nodeSelector: nodeSelector },
  // **Note:** This function merges passed data with existing values
  withNodeSelectorMixin(nodeSelector): { nodeSelector+: nodeSelector },
  withPodAnnotations(podAnnotations): { podAnnotations: podAnnotations },
  // **Note:** This function merges passed data with existing values
  withPodAnnotationsMixin(podAnnotations): { podAnnotations+: podAnnotations },
  withPodDisruptionBudget(podDisruptionBudget): { podDisruptionBudget: podDisruptionBudget },
  // **Note:** This function merges passed data with existing values
  withPodDisruptionBudgetMixin(podDisruptionBudget): { podDisruptionBudget+: podDisruptionBudget },
  withPodLabels(podLabels): { podLabels: podLabels },
  // **Note:** This function merges passed data with existing values
  withPodLabelsMixin(podLabels): { podLabels+: podLabels },
  withPodManagementPolicy(podManagementPolicy): { podManagementPolicy: podManagementPolicy },
  withPodSecurityContext(podSecurityContext): { podSecurityContext: podSecurityContext },
  // **Note:** This function merges passed data with existing values
  withPodSecurityContextMixin(podSecurityContext): { podSecurityContext+: podSecurityContext },
  withPriorityClassName(priorityClassName): { priorityClassName: priorityClassName },
  withPrometheusRule(prometheusRule): { prometheusRule: prometheusRule },
  // **Note:** This function merges passed data with existing values
  withPrometheusRuleMixin(prometheusRule): { prometheusRule+: prometheusRule },
  withProxy(proxy): { proxy: proxy },
  // **Note:** This function merges passed data with existing values
  withProxyMixin(proxy): { proxy+: proxy },
  withRbac(rbac): { rbac: rbac },
  // **Note:** This function merges passed data with existing values
  withRbacMixin(rbac): { rbac+: rbac },
  withReadinessProbe(readinessProbe): { readinessProbe: readinessProbe },
  withReplicas(replicas): { replicas: replicas },
  withResources(resources): { resources: resources },
  // **Note:** This function merges passed data with existing values
  withResourcesMixin(resources): { resources+: resources },
  withRestartPolicy(restartPolicy): { restartPolicy: restartPolicy },
  withRoute(route): { route: route },
  // **Note:** This function merges passed data with existing values
  withRouteMixin(route): { route+: route },
  withSecrets(secrets): { secrets: secrets },
  // **Note:** This function merges passed data with existing values
  withSecretsMixin(secrets): { secrets+: secrets },
  withSecurityContext(securityContext): { securityContext: securityContext },
  // **Note:** This function merges passed data with existing values
  withSecurityContextMixin(securityContext): { securityContext+: securityContext },
  withService(service): { service: service },
  withServiceAccount(serviceAccount): { serviceAccount: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceAccountMixin(serviceAccount): { serviceAccount+: serviceAccount },
  withServiceHeadless(serviceHeadless): { serviceHeadless: serviceHeadless },
  // **Note:** This function merges passed data with existing values
  withServiceHeadlessMixin(serviceHeadless): { serviceHeadless+: serviceHeadless },
  // **Note:** This function merges passed data with existing values
  withServiceMixin(service): { service+: service },
  withServiceMonitor(serviceMonitor): { serviceMonitor: serviceMonitor },
  // **Note:** This function merges passed data with existing values
  withServiceMonitorMixin(serviceMonitor): { serviceMonitor+: serviceMonitor },
  withStatefulsetAnnotations(statefulsetAnnotations): { statefulsetAnnotations: statefulsetAnnotations },
  // **Note:** This function merges passed data with existing values
  withStatefulsetAnnotationsMixin(statefulsetAnnotations): { statefulsetAnnotations+: statefulsetAnnotations },
  withStatefulsetLabels(statefulsetLabels): { statefulsetLabels: statefulsetLabels },
  // **Note:** This function merges passed data with existing values
  withStatefulsetLabelsMixin(statefulsetLabels): { statefulsetLabels+: statefulsetLabels },
  withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { terminationGracePeriodSeconds: terminationGracePeriodSeconds },
  withTest(test): { test: test },
  // **Note:** This function merges passed data with existing values
  withTestMixin(test): { test+: test },
  withTolerations(tolerations): { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // **Note:** This function appends passed data to existing values
  withTolerationsMixin(tolerations): { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  withUpdateStrategy(updateStrategy): { updateStrategy: updateStrategy },
  withVolumeClaimTemplates(volumeClaimTemplates): { volumeClaimTemplates: volumeClaimTemplates },
}
