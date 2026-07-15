abstract class Failure {
  final String message;
  const Failure(this.message);
}

final class NetworkFailure extends Failure {
  const NetworkFailure([
    super.message = 'No connection. Check your network and try again.',
  ]);
}

final class ValidationFailure extends Failure {
  const ValidationFailure(super.message);
}

final class QuoteExpiredFailure extends Failure {
  const QuoteExpiredFailure([
    super.message = 'This quote expired. Please get a new one.',
  ]);
}

final class QuoteNotFoundFailure extends Failure {
  const QuoteNotFoundFailure([super.message = 'Quote not found.']);
}

final class ServerFailure extends Failure {
  const ServerFailure([
    super.message = 'Something went wrong. Please try again.',
  ]);
}

final class QuoteAlreadyUsedFailure extends Failure {
  const QuoteAlreadyUsedFailure([
    super.message = 'This quote was already used for a transfer.',
  ]);
}
