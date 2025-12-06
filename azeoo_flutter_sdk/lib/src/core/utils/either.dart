/// Functional programming utility for handling success/failure states
abstract class Either<L, R> {
  const Either();

  bool get isLeft;
  bool get isRight;

  T fold<T>(T Function(L left) ifLeft, T Function(R right) ifRight);
  
  Either<L, T> map<T>(T Function(R right) f);
  Either<T, R> mapLeft<T>(T Function(L left) f);
  
  R getOrElse(R Function() defaultValue);
}

class Left<L, R> extends Either<L, R> {
  final L value;

  const Left(this.value);

  @override
  bool get isLeft => true;

  @override
  bool get isRight => false;

  @override
  T fold<T>(T Function(L left) ifLeft, T Function(R right) ifRight) {
    return ifLeft(value);
  }

  @override
  Either<L, T> map<T>(T Function(R right) f) {
    return Left(value);
  }

  @override
  Either<T, R> mapLeft<T>(T Function(L left) f) {
    return Left(f(value));
  }

  @override
  R getOrElse(R Function() defaultValue) {
    return defaultValue();
  }
}

class Right<L, R> extends Either<L, R> {
  final R value;

  const Right(this.value);

  @override
  bool get isLeft => false;

  @override
  bool get isRight => true;

  @override
  T fold<T>(T Function(L left) ifLeft, T Function(R right) ifRight) {
    return ifRight(value);
  }

  @override
  Either<L, T> map<T>(T Function(R right) f) {
    return Right(f(value));
  }

  @override
  Either<T, R> mapLeft<T>(T Function(L left) f) {
    return Right(value);
  }

  @override
  R getOrElse(R Function() defaultValue) {
    return value;
  }
}



