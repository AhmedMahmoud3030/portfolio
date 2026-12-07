/// An error a repository reports to the presentation layer.
class Failure implements Exception {
  const Failure(this.message, [this.cause]);

  final String message;
  final Object? cause;

  @override
  String toString() => 'Failure: $message${cause == null ? '' : ' ($cause)'}';
}
