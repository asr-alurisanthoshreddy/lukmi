import '../../models/interest.dart';

class InterestMockData {
  static List<Interest> getMockInterests() {
    return const [
      Interest(id: 'int_1', name: 'Photography', category: 'Creative'),
      Interest(id: 'int_2', name: 'Photo Editing', category: 'Creative'),
      Interest(id: 'int_3', name: 'Phone Photography', category: 'Creative'),
      Interest(id: 'int_4', name: 'Travel', category: 'Lifestyle'),
      Interest(id: 'int_5', name: 'Music', category: 'Entertainment'),
      Interest(id: 'int_6', name: 'Digital Art', category: 'Creative'),
      Interest(id: 'int_7', name: 'Gaming', category: 'Entertainment'),
      Interest(id: 'int_8', name: 'Tech', category: 'Technology'),
      Interest(id: 'int_9', name: 'Coffee', category: 'Lifestyle'),
      Interest(id: 'int_10', name: 'Fitness', category: 'Health'),
      Interest(id: 'int_11', name: 'Yoga', category: 'Health'),
      Interest(id: 'int_12', name: 'Fashion', category: 'Lifestyle'),
      Interest(id: 'int_13', name: 'UI/UX Design', category: 'Technology'),
      Interest(id: 'int_14', name: 'Poetry', category: 'Creative'),
    ];
  }
}
