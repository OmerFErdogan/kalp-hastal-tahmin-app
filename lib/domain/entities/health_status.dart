class HealthStatus {
  final String status;
  final bool modelLoaded;
  final bool scalerLoaded;

  const HealthStatus({
    required this.status,
    required this.modelLoaded,
    required this.scalerLoaded,
  });

  bool get isHealthy => status == 'healthy' && modelLoaded;
}
