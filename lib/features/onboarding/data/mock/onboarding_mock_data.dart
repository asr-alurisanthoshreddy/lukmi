import '../../models/onboarding_profile_suggestion.dart';
import '../../models/onboarding_question.dart';

class OnboardingMockData {
  static List<Map<String, String>> getSupportedLanguages() {
    return const [
      {'name': 'English', 'code': 'en', 'nativeName': 'English'},
      {'name': 'Spanish', 'code': 'es', 'nativeName': 'Español'},
      {'name': 'French', 'code': 'fr', 'nativeName': 'Français'},
      {'name': 'German', 'code': 'de', 'nativeName': 'Deutsch'},
      {'name': 'Hindi', 'code': 'hi', 'nativeName': 'हिन्दी'},
      {'name': 'Telugu', 'code': 'te', 'nativeName': 'తెలుగు'},
      {'name': 'Tamil', 'code': 'ta', 'nativeName': 'தமிழ்'},
      {'name': 'Arabic', 'code': 'ar', 'nativeName': 'العربية'},
      {'name': 'Mandarin', 'code': 'zh', 'nativeName': '中文'},
      {'name': 'Japanese', 'code': 'ja', 'nativeName': '日本語'},
      {'name': 'Portuguese', 'code': 'pt', 'nativeName': 'Português'},
      {'name': 'Italian', 'code': 'it', 'nativeName': 'Italiano'},
      {'name': 'Russian', 'code': 'ru', 'nativeName': 'Русский'},
    ];
  }

  static List<OnboardingQuestion> getQuestions() {
    return const [
      OnboardingQuestion(
        id: 'q1_passions',
        order: 1,
        category: 'Interests & Hobbies',
        questionText: 'What are your main creative passions and hobbies?',
        localizedTexts: {
          'en': 'What are your main creative passions and hobbies?',
          'es': '¿Cuáles son tus principales pasiones creativas y pasatiempos?',
          'fr': 'Quelles sont vos principales passions créatives et loisirs?',
          'hi': 'आपकी मुख्य रचनात्मक रुचियां और शौक क्या हैं?',
          'te': 'మీ ప్రధాన సృజనాత్మక ఆసక్తులు మరియు వ్యాపకాలు ఏమిటి?',
        },
      ),
      OnboardingQuestion(
        id: 'q2_events',
        order: 2,
        category: 'Social Events',
        questionText: 'What kind of events or social gatherings do you enjoy attending?',
        localizedTexts: {
          'en': 'What kind of events or social gatherings do you enjoy attending?',
          'es': '¿Qué tipo de eventos o reuniones sociales te gusta asistir?',
          'fr': 'À quel genre d\'événements ou de rassemblements aimez-vous assister?',
          'hi': 'आप किस प्रकार के कार्यक्रमों या सामाजिक आयोजनों में भाग लेना पसंद करते हैं?',
          'te': 'మీరు ఏ రకమైన ఈవెంట్‌లు లేదా సామాజిక సమావేశాలకు హాజరుకావడానికి ఇష్టపడతారు?',
        },
      ),
      OnboardingQuestion(
        id: 'q3_work',
        order: 3,
        category: 'Work & Skills',
        questionText: 'Tell us about your professional background or field of work.',
        localizedTexts: {
          'en': 'Tell us about your professional background or field of work.',
          'es': 'Cuéntanos sobre tu formación profesional o campo de trabajo.',
          'fr': 'Parlez-nous de votre parcours professionnel ou de votre domaine d\'activité.',
          'hi': 'हमें अपनी व्यावसायिक पृष्ठभूमि या कार्य क्षेत्र के बारे में बताएं।',
          'te': 'మీ వృత్తిపరమైన నేపథ్యం లేదా పని రంగాన్ని గురించి మాకు చెప్పండి.',
        },
      ),
      OnboardingQuestion(
        id: 'q4_music_art',
        order: 4,
        category: 'Art & Entertainment',
        questionText: 'What music genres, art forms, or entertainment inspire you most?',
        localizedTexts: {
          'en': 'What music genres, art forms, or entertainment inspire you most?',
          'es': '¿Qué géneros musicales, formas de arte o entretenimiento te inspiran más?',
          'fr': 'Quels genres musicaux, formes d\'art ou divertissements vous inspirent le plus?',
          'hi': 'कौन से संगीत शैली, कला रूप या मनोरंजन आपको सबसे ज्यादा प्रेरित करते हैं?',
          'te': 'ఏ సంగీత రకాలు, కళారూపాలు లేదా వినోదం మిమ్మల్ని ఎక్కువగా ప్రేరేపిస్తాయి?',
        },
      ),
      OnboardingQuestion(
        id: 'q5_lifestyle',
        order: 5,
        category: 'Lifestyle & Fitness',
        questionText: 'What lifestyle or fitness activities do you actively participate in?',
        localizedTexts: {
          'en': 'What lifestyle or fitness activities do you actively participate in?',
          'es': '¿En qué actividades de estilo de vida o fitness participas activamente?',
          'fr': 'À quelles activités de mode de vie ou de remise en forme participez-vous?',
          'hi': 'आप किन जीवनशैली या फिटनेस गतिविधियों में सक्रिय रूप से भाग लेते हैं?',
          'te': 'మీరు ఏ జీవనశైలి లేదా ఫిట్‌నెస్ కార్యకలాపాలలో చురుకుగా పాల్గొంటారు?',
        },
      ),
      OnboardingQuestion(
        id: 'q6_goals',
        order: 6,
        category: 'Goals on Lukmi',
        questionText: 'What are you hoping to discover or achieve on Lukmi?',
        localizedTexts: {
          'en': 'What are you hoping to discover or achieve on Lukmi?',
          'es': '¿Qué esperas descubrir o lograr en Lukmi?',
          'fr': 'Que espérez-vous découvrir ou accomplir sur Lukmi?',
          'hi': 'आप लुक्मी पर क्या खोजना या हासिल करना चाहते हैं?',
          'te': 'మీరు లుక్మీలో ఏమి కనుగొనాలని లేదా సాధించాలని ఆశిస్తున్నారు?',
        },
      ),
    ];
  }

  static List<OnboardingProfileSuggestion> getProfileSuggestions() {
    return [
      const OnboardingProfileSuggestion(
        category: 'Interests & Passions',
        suggestedOptions: ['Photography', 'Travel', 'Digital Art', 'Music Production', 'Tech Trends'],
        selectedOptions: ['Photography', 'Travel', 'Music Production'],
      ),
      const OnboardingProfileSuggestion(
        category: 'Hobbies & Activities',
        suggestedOptions: ['Coffee Brewing', 'Hiking', 'Yoga', 'Vinyl Collecting', 'Filmmaking'],
        selectedOptions: ['Coffee Brewing', 'Hiking'],
      ),
      const OnboardingProfileSuggestion(
        category: 'Work & Professional',
        suggestedOptions: ['Visual Artist', 'Software Engineering', 'UI/UX Design', 'Content Creator'],
        selectedOptions: ['Visual Artist', 'Content Creator'],
      ),
      const OnboardingProfileSuggestion(
        category: 'Lifestyle Preferences',
        suggestedOptions: ['Live Concerts', 'Social Mixers', 'Art Exhibitions', 'Tech Meetups'],
        selectedOptions: ['Live Concerts', 'Art Exhibitions'],
      ),
    ];
  }
}
