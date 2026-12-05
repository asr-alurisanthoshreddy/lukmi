class EventsMockData {
  static List<String> getCategories() {
    return [
      'All',
      'Screenings',
      'Comedy',
      'Attractions',
      'Music',
      'Parties',
      'Theater',
    ];
  }

  static List<Map<String, dynamic>> getMovies() {
    return [
      {
        'title': 'Yeh Prem Mol Liya',
        'rating': '8.3',
        'votes': '13.4K+ votes',
        'badge': 'Buy 1 get 1 free ticket*',
        'imageUrl':
            'https://images.unsplash.com/photo-1536440136628-849c177e76a1?auto=format&fit=crop&w=400&q=80',
      },
      {
        'title': 'Maatrubhumi: May War Rest in Peace',
        'rating': '8.8',
        'votes': '6.8K+ votes',
        'badge': 'PROMOTED',
        'imageUrl':
            'https://images.unsplash.com/photo-1485846234645-a62644f84728?auto=format&fit=crop&w=400&q=80',
      },
      {
        'title': 'Alias Grace',
        'rating': '8.5',
        'votes': '9.1K+ votes',
        'badge': 'PROMOTED',
        'imageUrl':
            'https://images.unsplash.com/photo-1517604931442-7e0c8ed2963c?auto=format&fit=crop&w=400&q=80',
      },
    ];
  }

  static List<Map<String, dynamic>> getLiveEvents() {
    return [
      {
        'title': 'Naughty@40 - A Standup Comedy Show',
        'category': 'Comedy Shows',
        'date': '12 Dec 2026',
        'location': 'Brew Commune Cafe: Hyderabad',
        'offer': '10% off up to ₹50*',
        'artistAvatar':
            'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=150&q=80',
      },
      {
        'title': 'Acoustic Sunset Live Music Festival',
        'category': 'Live Concert',
        'date': '18 Dec 2026',
        'location': 'The Amphitheater: Hyderabad',
        'offer': '15% off with RBL Cards',
        'artistAvatar':
            'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=150&q=80',
      },
    ];
  }

  static List<Map<String, dynamic>> getParties() {
    return [
      {
        'title': 'THE PRISM CIRCUS 2027 ft KARTHIK',
        'date': 'Thu, 31 Dec',
        'location': 'Prism Club and Kitchen: Hyderabad',
        'imageUrl':
            'https://images.unsplash.com/photo-1492684223066-81342ee5ff30?auto=format&fit=crop&w=500&q=80',
      },
      {
        'title': 'NEW YEAR CARNIVAL 2027 - The Luxurious Celebration',
        'date': 'Thu, 31 Dec',
        'location': 'Sandhya Convention: Hyderabad',
        'imageUrl':
            'https://images.unsplash.com/photo-1514525253161-7a46d19cd819?auto=format&fit=crop&w=500&q=80',
      },
    ];
  }
}
