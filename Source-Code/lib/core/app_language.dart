import 'package:material_ui/material_ui.dart';

class AppLanguage {
  const AppLanguage({
    required this.code,
    required this.name,
    required this.nativeName,
    this.isRtl = false,
  });

  final String code;
  final String name;
  final String nativeName;
  final bool isRtl;
}

abstract final class AppLanguages {
  static const all = <AppLanguage>[
    AppLanguage(code: 'en', name: 'English', nativeName: 'English'),
    AppLanguage(code: 'ta', name: 'Tamil', nativeName: 'தமிழ்'),
    AppLanguage(code: 'hi', name: 'Hindi', nativeName: 'हिन्दी'),
    AppLanguage(code: 'es', name: 'Spanish', nativeName: 'Español'),
    AppLanguage(code: 'fr', name: 'French', nativeName: 'Français'),
    AppLanguage(code: 'ar', name: 'Arabic', nativeName: 'العربية', isRtl: true),
    AppLanguage(code: 'zh', name: 'Chinese', nativeName: '中文'),
    AppLanguage(code: 'ja', name: 'Japanese', nativeName: '日本語'),
    AppLanguage(code: 'ko', name: 'Korean', nativeName: '한국어'),
    AppLanguage(code: 'pt', name: 'Portuguese', nativeName: 'Português'),
    AppLanguage(code: 'ru', name: 'Russian', nativeName: 'Русский'),
    AppLanguage(code: 'de', name: 'German', nativeName: 'Deutsch'),
    AppLanguage(code: 'id', name: 'Indonesian', nativeName: 'Bahasa Indonesia'),
    AppLanguage(code: 'ms', name: 'Malay', nativeName: 'Bahasa Melayu'),
    AppLanguage(code: 'bn', name: 'Bengali', nativeName: 'বাংলা'),
    AppLanguage(code: 'te', name: 'Telugu', nativeName: 'తెలుగు'),
    AppLanguage(code: 'ml', name: 'Malayalam', nativeName: 'മലയാളം'),
    AppLanguage(code: 'kn', name: 'Kannada', nativeName: 'ಕನ್ನಡ'),
    AppLanguage(code: 'mr', name: 'Marathi', nativeName: 'मराठी'),
    AppLanguage(code: 'ur', name: 'Urdu', nativeName: 'اردو', isRtl: true),
    AppLanguage(code: 'it', name: 'Italian', nativeName: 'Italiano'),
    AppLanguage(code: 'tr', name: 'Turkish', nativeName: 'Türkçe'),
    AppLanguage(code: 'vi', name: 'Vietnamese', nativeName: 'Tiếng Việt'),
    AppLanguage(code: 'th', name: 'Thai', nativeName: 'ไทย'),
    AppLanguage(code: 'nl', name: 'Dutch', nativeName: 'Nederlands'),
    AppLanguage(code: 'pl', name: 'Polish', nativeName: 'Polski'),
    AppLanguage(code: 'uk', name: 'Ukrainian', nativeName: 'Українська'),
    AppLanguage(code: 'fil', name: 'Filipino', nativeName: 'Filipino'),
    AppLanguage(code: 'fa', name: 'Persian', nativeName: 'فارسی', isRtl: true),
    AppLanguage(code: 'sw', name: 'Swahili', nativeName: 'Kiswahili'),
    AppLanguage(code: 'el', name: 'Greek', nativeName: 'Ελληνικά'),
    AppLanguage(code: 'he', name: 'Hebrew', nativeName: 'עברית', isRtl: true),
    AppLanguage(code: 'sv', name: 'Swedish', nativeName: 'Svenska'),
    AppLanguage(code: 'no', name: 'Norwegian', nativeName: 'Norsk'),
    AppLanguage(code: 'da', name: 'Danish', nativeName: 'Dansk'),
    AppLanguage(code: 'fi', name: 'Finnish', nativeName: 'Suomi'),
    AppLanguage(code: 'cs', name: 'Czech', nativeName: 'Čeština'),
    AppLanguage(code: 'ro', name: 'Romanian', nativeName: 'Română'),
    AppLanguage(code: 'hu', name: 'Hungarian', nativeName: 'Magyar'),
    AppLanguage(code: 'gu', name: 'Gujarati', nativeName: 'ગુજરાતી'),
    AppLanguage(code: 'pa', name: 'Punjabi', nativeName: 'ਪੰਜਾਬੀ'),
    AppLanguage(code: 'ne', name: 'Nepali', nativeName: 'नेपाली'),
    AppLanguage(code: 'si', name: 'Sinhala', nativeName: 'සිංහල'),
    AppLanguage(code: 'my', name: 'Burmese', nativeName: 'မြန်မာ'),
    AppLanguage(code: 'km', name: 'Khmer', nativeName: 'ខ្មែរ'),
    AppLanguage(code: 'he', name: 'Hebrew', nativeName: 'עברית', isRtl: true),
  ];

  static AppLanguage byCode(String code) =>
      all.firstWhere((lang) => lang.code == code, orElse: () => all.first);
}

class AppStrings {
  const AppStrings._(this._map);

  final Map<String, String> _map;

  String get(String key) => _map[key] ?? _en[key] ?? key;

  static AppStrings of(String code) => AppStrings._(_translations[code] ?? _en);

  static const _en = <String, String>{
    'subtitle': 'Tsunami Safety Dashboard',
    'golden_rule':
        'Golden Rule: If you feel a strong or long earthquake near the coast, move to high ground immediately.',
    'nav_home': 'Home',
    'nav_alerts': 'Alerts',
    'nav_map': 'Map',
    'nav_checklist': 'Checklist',
    'nav_guide': 'Guide',
    'critical_targets': 'Critical Safety Targets',
    'explore_navigate': 'Explore & Navigate',
    'important_info': 'Important Safety Information',
    'emergency_contacts': 'Emergency Contacts',
    'select_language': 'Select Language',
    'search_language': 'Search languages...',
  };

  static const _translations = <String, Map<String, String>>{
    'en': _en,
    'ta': {
      'subtitle': 'சுனாமி பாதுகாப்பு டாஷ்போர்டு',
      'golden_rule':
          'பொன்விதி: கடற்கரை அருகே வலுவான அல்லது நீண்ட நிலநடுக்கம் ஏற்பட்டால், உடனடியாக உயரமான இடத்திற்குச் செல்லுங்கள்.',
      'nav_home': 'முகப்பு',
      'nav_alerts': 'எச்சரிக்கை',
      'nav_map': 'வரைபடம்',
      'nav_checklist': 'பட்டியல்',
      'nav_guide': 'வழிகாட்டி',
      'critical_targets': 'முக்கிய பாதுகாப்பு இலக்குகள்',
      'explore_navigate': 'ஆராய்ந்து செல்லுங்கள்',
      'important_info': 'முக்கிய பாதுகாப்பு தகவல்',
      'emergency_contacts': 'அவசர தொடர்பு எண்கள்',
      'select_language': 'மொழியைத் தேர்ந்தெடு',
      'search_language': 'மொழிகளைத் தேடுங்கள்...',
    },
    'hi': {
      'subtitle': 'सुनामी सुरक्षा डैशबोर्ड',
      'golden_rule':
          'सुनहरा नियम: यदि तट के पास तेज़ या लंबा भूकंप महसूस हो, तो तुरंत ऊँचे स्थान पर जाएँ।',
      'nav_home': 'होम',
      'nav_alerts': 'अलर्ट',
      'nav_map': 'नक्शा',
      'nav_checklist': 'सूची',
      'nav_guide': 'गाइड',
      'critical_targets': 'महत्वपूर्ण सुरक्षा लक्ष्य',
      'explore_navigate': 'खोजें और जाएँ',
      'important_info': 'महत्वपूर्ण सुरक्षा जानकारी',
      'emergency_contacts': 'आपातकालीन संपर्क',
      'select_language': 'भाषा चुनें',
      'search_language': 'भाषाएँ खोजें...',
    },
    'es': {
      'subtitle': 'Panel de Seguridad ante Tsunamis',
      'golden_rule':
          'Regla de oro: Si sientes un terremoto fuerte o largo cerca de la costa, dirígete de inmediato a terreno alto.',
      'nav_home': 'Inicio',
      'nav_alerts': 'Alertas',
      'nav_map': 'Mapa',
      'nav_checklist': 'Lista',
      'nav_guide': 'Guía',
      'critical_targets': 'Objetivos Críticos',
      'explore_navigate': 'Explorar y Navegar',
      'important_info': 'Información de Seguridad',
      'emergency_contacts': 'Contactos de Emergencia',
      'select_language': 'Seleccionar Idioma',
      'search_language': 'Buscar idiomas...',
    },
    'fr': {
      'subtitle': 'Tableau de Bord Sécurité Tsunami',
      'golden_rule':
          'Règle d’or : si vous ressentez un séisme fort ou long près de la côte, rejoignez immédiatement les hauteurs.',
      'nav_home': 'Accueil',
      'nav_alerts': 'Alertes',
      'nav_map': 'Carte',
      'nav_checklist': 'Liste',
      'nav_guide': 'Guide',
      'critical_targets': 'Objectifs de Sécurité',
      'explore_navigate': 'Explorer',
      'important_info': 'Consignes de Sécurité',
      'emergency_contacts': 'Numéros d’Urgence',
      'select_language': 'Choisir la Langue',
      'search_language': 'Rechercher une langue...',
    },
    'ar': {
      'subtitle': 'لوحة السلامة من التسونامي',
      'golden_rule':
          'القاعدة الذهبية: إذا شعرت بزلزال قوي أو طويل قرب الساحل، انتقل فوراً إلى أرض مرتفعة.',
      'nav_home': 'الرئيسية',
      'nav_alerts': 'التنبيهات',
      'nav_map': 'الخريطة',
      'nav_checklist': 'القائمة',
      'nav_guide': 'الدليل',
      'critical_targets': 'أهداف السلامة',
      'explore_navigate': 'استكشف',
      'important_info': 'معلومات السلامة الهامة',
      'emergency_contacts': 'أرقام الطوارئ',
      'select_language': 'اختر اللغة',
      'search_language': 'ابحث عن لغة...',
    },
    'zh': {
      'subtitle': '海啸安全仪表板',
      'golden_rule': '黄金法则：如果在海岸附近感到强烈或持续的地震，请立即前往高处。',
      'nav_home': '首页',
      'nav_alerts': '警报',
      'nav_map': '地图',
      'nav_checklist': '清单',
      'nav_guide': '指南',
      'critical_targets': '关键安全目标',
      'explore_navigate': '浏览与导航',
      'important_info': '重要安全信息',
      'emergency_contacts': '紧急联系方式',
      'select_language': '选择语言',
      'search_language': '搜索语言...',
    },
    'ja': {
      'subtitle': '津波安全ダッシュボード',
      'golden_rule': '鉄則：海岸近くで強い揺れや長い揺れを感じたら、直ちに高台へ避難してください。',
      'nav_home': 'ホーム',
      'nav_alerts': '警報',
      'nav_map': '地図',
      'nav_checklist': '持ち物',
      'nav_guide': 'ガイド',
      'critical_targets': '重要な安全目標',
      'explore_navigate': 'メニュー',
      'important_info': '重要な安全情報',
      'emergency_contacts': '緊急連絡先',
      'select_language': '言語を選択',
      'search_language': '言語を検索...',
    },
  };
}

class LanguageSelectorSheet extends StatefulWidget {
  const LanguageSelectorSheet({
    super.key,
    required this.selectedCode,
    required this.onSelected,
  });

  final String selectedCode;
  final ValueChanged<AppLanguage> onSelected;

  @override
  State<LanguageSelectorSheet> createState() => _LanguageSelectorSheetState();
}

class _LanguageSelectorSheetState extends State<LanguageSelectorSheet> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final seen = <String>{};
    final uniqueLanguages = AppLanguages.all.where((l) => seen.add(l.code)).toList();
    final filtered = uniqueLanguages.where((lang) {
      final q = _query.trim().toLowerCase();
      if (q.isEmpty) return true;
      return lang.name.toLowerCase().contains(q) ||
          lang.nativeName.toLowerCase().contains(q) ||
          lang.code.toLowerCase().contains(q);
    }).toList();

    final strings = AppStrings.of(widget.selectedCode);

    return SafeArea(
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.72,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    strings.get('select_language'),
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    decoration: InputDecoration(
                      hintText: strings.get('search_language'),
                      prefixIcon: const Icon(Icons.search_rounded),
                      filled: true,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    onChanged: (value) => setState(() => _query = value),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: filtered.length,
                itemBuilder: (context, index) {
                  final lang = filtered[index];
                  final selected = lang.code == widget.selectedCode;
                  return ListTile(
                    leading: CircleAvatar(
                      radius: 16,
                      child: Text(
                        lang.code.toUpperCase(),
                        style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                      ),
                    ),
                    title: Text(
                      lang.nativeName,
                      style: TextStyle(
                        fontWeight: selected ? FontWeight.bold : FontWeight.w500,
                      ),
                    ),
                    subtitle: Text(lang.name),
                    trailing: selected
                        ? const Icon(Icons.check_circle_rounded)
                        : null,
                    onTap: () {
                      widget.onSelected(lang);
                      Navigator.of(context).pop();
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
