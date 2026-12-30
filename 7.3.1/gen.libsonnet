{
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
  mapExtraPorts(f): { extraPorts: std.map(f, super.extraPorts) },
  // Transforms each element using the function f.
  mapHostAliases(f): { hostAliases: std.map(f, super.hostAliases) },
  // Transforms each element using the function f.
  mapImagePullSecrets(f): { imagePullSecrets: std.map(f, super.imagePullSecrets) },
  // Transforms the element whose `name` matches using transformFunc.
  mapImagePullSecretsByName(name, transformFunc): { imagePullSecrets: [if c.name == name then transformFunc(c) else c for c in super.imagePullSecrets] },
  withAffinity(affinity): { affinity: affinity },
  withArgs(args): { args: if std.isArray(v=args) then args else [args] },
  // **Note:** This function appends passed data to existing values
  withArgsMixin(args): { args+: if std.isArray(v=args) then args else [args] },
  withClusterDomain(clusterDomain): { clusterDomain: clusterDomain },
  withCommand(command): { command: if std.isArray(v=command) then command else [command] },
  // **Note:** This function appends passed data to existing values
  withCommandMixin(command): { command+: if std.isArray(v=command) then command else [command] },
  withCommonLabels(commonLabels): { commonLabels: commonLabels },
  // **Note:** This function merges passed data with existing values
  withCommonLabelsMixin(commonLabels): { commonLabels+: commonLabels },
  withEnableServiceLinks(enableServiceLinks): { enableServiceLinks: enableServiceLinks },
  withExtraContainers(extraContainers): { extraContainers: extraContainers },
  withExtraEnv(extraEnv): { extraEnv: extraEnv },
  withExtraEnvFrom(extraEnvFrom): { extraEnvFrom: extraEnvFrom },
  withExtraInitContainers(extraInitContainers): { extraInitContainers: extraInitContainers },
  withExtraPorts(extraPorts): { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] },
  // **Note:** This function appends passed data to existing values
  withExtraPortsMixin(extraPorts): { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] },
  withExtraVolumeMounts(extraVolumeMounts): { extraVolumeMounts: extraVolumeMounts },
  withExtraVolumes(extraVolumes): { extraVolumes: extraVolumes },
  withFullnameOverride(fullnameOverride): { fullnameOverride: fullnameOverride },
  withHostAliases(hostAliases): { hostAliases: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] },
  // **Note:** This function appends passed data to existing values
  withHostAliasesMixin(hostAliases): { hostAliases+: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] },
  withHttp(http): { http: http },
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
  withVolumeClaimTemplates(volumeClaimTemplates): { volumeClaimTemplates: volumeClaimTemplates },
}
