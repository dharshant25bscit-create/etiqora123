import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import '../data/cultural_categories_data.dart';
import '../data/cultures_data.dart';
import '../data/etiquette_guide_data.dart';
import '../data/quiz_data.dart';
import '../models/country_culture.dart';
import 'favorites_manager.dart';

class FirestoreCollections {
  static const String countries = 'countries';
  static const String culturalCategories = 'cultural_categories';
  static const String etiquetteGuides = 'etiquette_guides';
  static const String quizQuestions = 'quiz_questions';
  static const String users = 'users';
  static const String favorites = 'favorites';
  static const String learningProgress = 'learning_progress';
}

class FirestoreService {
  FirestoreService({FirebaseFirestore? firestore})
      : _firestoreOverride = firestore;

  final FirebaseFirestore? _firestoreOverride;

  static bool get isAvailable => Firebase.apps.isNotEmpty;
  static const Duration _networkTimeout = Duration(seconds: 8);
  static const Duration _cacheTtl = Duration(minutes: 10);

  static final Map<String, List<Map<String, dynamic>>> _catalogCache = {};
  static final Map<String, DateTime> _cacheTimestamps = {};

  static void clearCache() {
    _catalogCache.clear();
    _cacheTimestamps.clear();
  }

  static void configureOfflinePersistence() {
    if (!isAvailable) return;
    try {
      FirebaseFirestore.instance.settings = const Settings(
        persistenceEnabled: true,
        cacheSizeBytes: Settings.CACHE_SIZE_UNLIMITED,
      );
    } catch (_) {
      // Ignore if Firestore settings were already locked for this session.
    }
  }

  List<Map<String, dynamic>>? _readCache(String key) {
    final cached = _catalogCache[key];
    final timestamp = _cacheTimestamps[key];
    if (cached == null || timestamp == null) return null;
    if (DateTime.now().difference(timestamp) > _cacheTtl) return null;
    return cached;
  }

  void _writeCache(String key, List<Map<String, dynamic>> data) {
    _catalogCache[key] = data;
    _cacheTimestamps[key] = DateTime.now();
  }

  Future<List<Map<String, dynamic>>> _fetchCollectionCached(
    String collection,
  ) async {
    final cached = _readCache(collection);
    if (cached != null) return cached;

    final db = _db;
    if (db == null) return [];
    try {
      final snap = await db.collection(collection).get().timeout(_networkTimeout);
      final data = snap.docs.map((doc) => doc.data()).toList();
      if (data.isNotEmpty) _writeCache(collection, data);
      return data;
    } catch (_) {
      return _catalogCache[collection] ?? [];
    }
  }

  FirebaseFirestore? get _db {
    if (_firestoreOverride != null) return _firestoreOverride;
    if (!isAvailable) return null;
    return FirebaseFirestore.instance;
  }

  String? get currentUserId {
    if (!isAvailable) return null;
    try {
      return FirebaseAuth.instance.currentUser?.uid;
    } catch (_) {
      return null;
    }
  }

  // ---------------------------------------------------------------------------
  // Catalog seeding (idempotent)
  // ---------------------------------------------------------------------------

  Future<void> seedCatalogIfEmpty() async {
    final db = _db;
    if (db == null) return;

    await Future.wait([
      _seedCountries(db),
      _seedCategories(db),
      _seedEtiquetteGuides(db),
      _seedQuizQuestions(db),
    ]);
  }

  Future<void> _seedCountries(FirebaseFirestore db) async {
    final ref = db.collection(FirestoreCollections.countries);
    final existing = await ref.limit(1).get();
    if (existing.docs.isNotEmpty) return;

    final batch = db.batch();
    for (final country in sampleCultures) {
      batch.set(ref.doc(country.id), _countryToMap(country));
    }
    await batch.commit();
  }

  Future<void> _seedCategories(FirebaseFirestore db) async {
    final ref = db.collection(FirestoreCollections.culturalCategories);
    final existing = await ref.limit(1).get();
    if (existing.docs.isNotEmpty) return;

    final batch = db.batch();
    for (final category in culturalCategories) {
      batch.set(ref.doc(category.id), {
        'id': category.id,
        'title': category.title,
        'shortLabel': category.shortLabel,
        'subtitle': category.subtitle,
        'description': category.description,
        'respectTip': category.respectTip,
        'examples': category.examples
            .map((e) => {
                  'country': e.country,
                  'flag': e.flag,
                  'insight': e.insight,
                })
            .toList(),
      });
    }
    await batch.commit();
  }

  Future<void> _seedEtiquetteGuides(FirebaseFirestore db) async {
    final ref = db.collection(FirestoreCollections.etiquetteGuides);
    final existing = await ref.limit(1).get();
    if (existing.docs.isNotEmpty) return;

    final batch = db.batch();
    for (final guide in etiquetteSituations) {
      batch.set(ref.doc(guide.id), {
        'id': guide.id,
        'filterLabel': guide.filterLabel,
        'title': guide.title,
        'summary': guide.summary,
        'whatToDo': guide.whatToDo,
        'whatToAvoid': guide.whatToAvoid,
        'quickTakeaway': guide.quickTakeaway,
        'countries': guide.countries,
      });
    }
    await batch.commit();
  }

  Future<void> _seedQuizQuestions(FirebaseFirestore db) async {
    final ref = db.collection(FirestoreCollections.quizQuestions);
    final existing = await ref.limit(1).get();
    if (existing.docs.isNotEmpty) return;

    final batch = db.batch();
    for (final q in culturalQuizQuestions) {
      batch.set(ref.doc(q.id), {
        'id': q.id,
        'country': q.country,
        'flag': q.flag,
        'category': q.category,
        'question': q.question,
        'options': q.options,
        'correctIndex': q.correctIndex,
        'explanation': q.explanation,
      });
    }
    await batch.commit();
  }

  Map<String, dynamic> _countryToMap(CountryCulture c) {
    return {
      'id': c.id,
      'name': c.name,
      'region': c.region,
      'capital': c.capital,
      'flag': c.flag,
      'tagline': c.tagline,
      'overview': c.overview,
      'greeting': c.greeting,
      'greetingMeaning': c.greetingMeaning,
      'etiquette': c.etiquette
          .map((e) => {'title': e.title, 'description': e.description})
          .toList(),
      'traditions': c.traditions
          .map((e) => {'title': e.title, 'description': e.description})
          .toList(),
      'customs': c.customs
          .map((e) => {'title': e.title, 'description': e.description})
          .toList(),
      'heritage': c.heritage
          .map((e) => {'title': e.title, 'description': e.description})
          .toList(),
      'culturalExamples': c.culturalExamples
          .map((e) => {'title': e.title, 'description': e.description})
          .toList(),
      'dos': c.dos,
      'donts': c.donts,
      'interestingFacts': c.interestingFacts,
    };
  }

  // ---------------------------------------------------------------------------
  // Fetch catalog collections (cached with safe network timeout)
  // ---------------------------------------------------------------------------

  Future<List<Map<String, dynamic>>> fetchCountries() =>
      _fetchCollectionCached(FirestoreCollections.countries);

  Future<List<Map<String, dynamic>>> fetchCategories() =>
      _fetchCollectionCached(FirestoreCollections.culturalCategories);

  Future<List<Map<String, dynamic>>> fetchEtiquetteGuides() =>
      _fetchCollectionCached(FirestoreCollections.etiquetteGuides);

  Future<List<Map<String, dynamic>>> fetchQuizQuestions() =>
      _fetchCollectionCached(FirestoreCollections.quizQuestions);

  // ---------------------------------------------------------------------------
  // User favorites sync
  // ---------------------------------------------------------------------------

  CollectionReference<Map<String, dynamic>>? _userFavoritesRef(String? uid) {
    final db = _db;
    if (db == null || uid == null || uid.isEmpty) return null;
    return db
        .collection(FirestoreCollections.users)
        .doc(uid)
        .collection(FirestoreCollections.favorites);
  }

  Future<void> saveFavorite(FavoriteItem item, {String? uid}) async {
    final ref = _userFavoritesRef(uid ?? currentUserId);
    if (ref == null) return;
    await ref.doc(item.id).set({
      'id': item.id,
      'type': item.type.name,
      'title': item.title,
      'subtitle': item.subtitle,
      'flag': item.flag,
      'countryId': item.countryId,
      'tipTopic': item.tipTopic,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> deleteFavorite(String id, {String? uid}) async {
    final ref = _userFavoritesRef(uid ?? currentUserId);
    if (ref == null) return;
    await ref.doc(id).delete();
  }

  Future<List<FavoriteItem>> fetchFavorites({String? uid}) async {
    final ref = _userFavoritesRef(uid ?? currentUserId);
    if (ref == null) return [];
    final snap = await ref.orderBy('updatedAt', descending: true).get();
    return snap.docs.map((doc) {
      final data = doc.data();
      final typeName = data['type'] as String? ?? 'country';
      final type = FavoriteType.values.firstWhere(
        (t) => t.name == typeName,
        orElse: () => FavoriteType.country,
      );
      return FavoriteItem(
        id: data['id'] as String? ?? doc.id,
        type: type,
        title: data['title'] as String? ?? '',
        subtitle: data['subtitle'] as String? ?? '',
        flag: data['flag'] as String? ?? '🌍',
        countryId: data['countryId'] as String?,
        tipTopic: data['tipTopic'] as String?,
      );
    }).toList();
  }

  // ---------------------------------------------------------------------------
  // User learning progress sync
  // ---------------------------------------------------------------------------

  DocumentReference<Map<String, dynamic>>? _userProgressDoc(String? uid) {
    final db = _db;
    if (db == null || uid == null || uid.isEmpty) return null;
    return db
        .collection(FirestoreCollections.users)
        .doc(uid)
        .collection(FirestoreCollections.learningProgress)
        .doc('summary');
  }

  Future<void> saveLearningProgress({
    required Set<String> completedTopicIds,
    required int quizAttempts,
    required int bestQuizScore,
    required int bestQuizTotal,
    required int lastQuizScore,
    required int lastQuizTotal,
    String? uid,
  }) async {
    final doc = _userProgressDoc(uid ?? currentUserId);
    if (doc == null) return;
    await doc.set({
      'completedTopicIds': completedTopicIds.toList(),
      'quizAttempts': quizAttempts,
      'bestQuizScore': bestQuizScore,
      'bestQuizTotal': bestQuizTotal,
      'lastQuizScore': lastQuizScore,
      'lastQuizTotal': lastQuizTotal,
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  Future<Map<String, dynamic>?> fetchLearningProgress({String? uid}) async {
    final doc = _userProgressDoc(uid ?? currentUserId);
    if (doc == null) return null;
    final snap = await doc.get();
    return snap.data();
  }
}
