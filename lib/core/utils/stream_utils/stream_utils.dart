extension StreamExt<T> on Stream<T> {
  Stream<T> startWith(T initialValue) {
    return Stream<T>.fromIterable([initialValue]).asyncExpand((_) => this);
  }
}