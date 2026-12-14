/// Every failure the app can show. The UI turns [messageKey] into
/// translated text, so users never see a raw error.
///
/// The data layer converts Dio and storage errors into these types.
sealed class AppException implements Exception {
  const AppException();

  /// Translation key for a friendly message.
  String get messageKey;
}

/// No connection, or the request timed out.
final class NetworkException extends AppException {
  const NetworkException();

  @override
  String get messageKey => 'failures.network';
}

/// The server answered with an error.
final class ServerException extends AppException {
  const ServerException([this.statusCode]);

  final int? statusCode;

  @override
  String get messageKey => 'failures.server';
}

/// Anything else.
final class UnknownException extends AppException {
  const UnknownException();

  @override
  String get messageKey => 'failures.unknown';
}
