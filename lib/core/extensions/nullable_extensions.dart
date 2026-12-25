extension NullableMap<T extends Object> on T? {
  R? map<R>(R? Function(T value) mapper) {
    final value = this;
    return value == null ? null : mapper(value);
  }
}
