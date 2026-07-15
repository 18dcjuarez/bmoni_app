import 'package:bmoni_app/core/error/failures.dart';

final class QuoteExpiredFailure extends Failure {
  const QuoteExpiredFailure([
    super.message = 'This quote expired. Please get a new one.',
  ]);
}

final class QuoteAlreadyUsedFailure extends Failure {
  const QuoteAlreadyUsedFailure([
    super.message = 'This quote was already used for a transfer.',
  ]);
}

final class QuoteNotFoundFailure extends Failure {
  const QuoteNotFoundFailure([super.message = 'Quote not found.']);
}
