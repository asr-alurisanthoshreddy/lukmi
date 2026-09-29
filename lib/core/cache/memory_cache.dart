class CacheItem<T> {
  final T data;
  final DateTime expiresAt;

  CacheItem(this.data, Duration ttl) : expiresAt = DateTime.now().add(ttl);

  bool get isExpired => DateTime.now().isAfter(expiresAt);
}

class MemoryCache {
  static final Map<String, CacheItem<dynamic>> _cache = {};

  static void set(String key, dynamic value, int ttlMinutes) {
    _cache[key] = CacheItem(value, Duration(minutes: ttlMinutes));
  }

  static dynamic get(String key) {
    final item = _cache[key];
    if (item == null) return null;
    if (item.isExpired) {
      _cache.remove(key);
      return null;
    }
    return item.data;
  }

  static void clear() => _cache.clear();
}
