abstract final class AppRoutePaths {
  static const battlePass = '/';
  static const tasks = '/tasks';
  static const battlePassClosed = '/battle-pass-closed';
  static const hostFeature = '/host-feature/:featureId';

  static String hostFeatureLocation(String featureId) {
    return '/host-feature/$featureId';
  }
}
