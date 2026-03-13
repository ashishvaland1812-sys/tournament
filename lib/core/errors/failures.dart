abstract class Failure {
  final String message;
  const Failure(this.message);
}

class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'Network error occurred']);
}

class ServerFailure extends Failure {
  const ServerFailure([super.message = 'Server error occurred']);
}

class AuthFailure extends Failure {
  const AuthFailure([super.message = 'Authentication failed']);
}

class InvalidCredentialsFailure extends Failure {
  const InvalidCredentialsFailure()
      : super('Invalid username or password');
}

class CacheFailure extends Failure {
  const CacheFailure([super.message = 'Cache error occurred']);
}

class InsufficientFundsFailure extends Failure {
  const InsufficientFundsFailure()
      : super('Insufficient wallet balance');
}

class TournamentFullFailure extends Failure {
  const TournamentFullFailure() : super('Tournament is full');
}

class AlreadyJoinedFailure extends Failure {
  const AlreadyJoinedFailure() : super('Already joined this tournament');
}
