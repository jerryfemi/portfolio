/// A value that tells listeners when it changes. Small on purpose: the site
/// only needs a little client state, so there's no state library.
class Observable<T> {
  Observable(this._value);

  T _value;
  final _listeners = <void Function()>[];

  T get value => _value;

  set value(T next) {
    if (next == _value) return;
    _value = next;
    for (final listener in List.of(_listeners)) {
      listener();
    }
  }

  void addListener(void Function() listener) => _listeners.add(listener);

  void removeListener(void Function() listener) => _listeners.remove(listener);

  void dispose() => _listeners.clear();
}
