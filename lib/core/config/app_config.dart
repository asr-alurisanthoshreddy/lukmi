import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppConfig {
  static Future<void> init() async {
    try {
      await dotenv.load(fileName: "env/.env");
    } catch (_) {
      // Fallback if env file doesn't load in certain test environments
    }
  }

  static String get apiBaseUrl => dotenv.env['API_BASE_URL'] ?? 'https://your-backend-url.com/api';
  static String get apiVersion => dotenv.env['API_VERSION'] ?? 'v1';
  
  static bool get enableMockApi => (dotenv.env['ENABLE_MOCK_API'] ?? 'true').toLowerCase() == 'true';
  static bool get enableApiLogging => (dotenv.env['ENABLE_API_LOGGING'] ?? 'false').toLowerCase() == 'true';
  
  static int get apiConnectTimeoutMs => int.parse(dotenv.env['API_CONNECT_TIMEOUT_MS'] ?? '15000');
  static int get apiReceiveTimeoutMs => int.parse(dotenv.env['API_RECEIVE_TIMEOUT_MS'] ?? '30000');
  
  static int get storyPageSize => int.parse(dotenv.env['STORY_PAGE_SIZE'] ?? '20');
  static int get discoveryPageSize => int.parse(dotenv.env['DISCOVERY_PAGE_SIZE'] ?? '20');
  static int get feedPageSize => int.parse(dotenv.env['FEED_PAGE_SIZE'] ?? '20');
  
  static int get discoveryPrefetchCount => int.parse(dotenv.env['DISCOVERY_PREFETCH_COUNT'] ?? '5');
  static double get feedPrefetchThreshold => double.parse(dotenv.env['FEED_PREFETCH_THRESHOLD'] ?? '0.8');
  
  static int get cacheStoriesTtlMinutes => int.parse(dotenv.env['CACHE_STORIES_TTL_MINUTES'] ?? '5');
  static int get cacheDiscoveryTtlMinutes => int.parse(dotenv.env['CACHE_DISCOVERY_TTL_MINUTES'] ?? '10');
  static int get cacheFeedTtlMinutes => int.parse(dotenv.env['CACHE_FEED_TTL_MINUTES'] ?? '5');
}
