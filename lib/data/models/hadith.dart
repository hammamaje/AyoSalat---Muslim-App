class Hadith {
  const Hadith({
    required this.id,
    required this.arabic,
    required this.translation,
    required this.source,
  });

  final int id;
  final String arabic;
  final String translation;
  final String source;

  static List<Hadith> get dailyHadiths => [
        const Hadith(
          id: 1,
          arabic:
              'إِنَّمَا الأَعْمَالُ بِالنِّيَّاتِ، وَإِنَّمَا لِكُلِّ امْرِئٍ مَا نَوَى',
          translation:
              'Sesungguhnya setiap amal perbuatan tergantung pada niatnya, dan sesungguhnya setiap orang akan mendapatkan apa yang ia niatkan.',
          source: 'HR. Bukhari & Muslim',
        ),
        const Hadith(
          id: 2,
          arabic:
              'الْمُسْلِمُ مَنْ سَلِمَ الْمُسْلِمُونَ مِنْ لِسَانِهِ وَيَدِهِ',
          translation:
              'Seorang muslim adalah orang yang muslim lainnya selamat dari gangguan lisan dan tangannya.',
          source: 'HR. Bukhari & Muslim',
        ),
        const Hadith(
          id: 3,
          arabic:
              'خَيْرُكُمْ مَنْ تَعَلَّمَ الْقُرْآنَ وَعَلَّمَهُ',
          translation:
              'Sebaik-baik kalian adalah yang mempelajari Al-Quran dan mengajarkannya.',
          source: 'HR. Bukhari',
        ),
        const Hadith(
          id: 4,
          arabic:
              'مَنْ كَانَ يُؤْمِنُ بِاللَّهِ وَالْيَوْمِ الآخِرِ فَلْيَقُلْ خَيْرًا أَوْ لِيَصْمُتْ',
          translation:
              'Barangsiapa beriman kepada Allah dan hari akhir, hendaklah ia berkata baik atau diam.',
          source: 'HR. Bukhari & Muslim',
        ),
        const Hadith(
          id: 5,
          arabic:
              'الدِّينُ النَّصِيحَةُ',
          translation:
              'Agama adalah nasihat.',
          source: 'HR. Muslim',
        ),
        const Hadith(
          id: 6,
          arabic:
              'لاَ يُؤْمِنُ أَحَدُكُمْ حَتَّى يُحِبَّ لأَخِيهِ مَا يُحِبُّ لِنَفْسِهِ',
          translation:
              'Tidak beriman seseorang di antara kalian hingga ia mencintai saudaranya sebagaimana ia mencintai dirinya sendiri.',
          source: 'HR. Bukhari & Muslim',
        ),
        const Hadith(
          id: 7,
          arabic:
              'الْمُؤْمِنُ الْقَوِيُّ خَيْرٌ وَأَحَبُّ إِلَى اللَّهِ مِنَ الْمُؤْمِنِ الضَّعِيفِ',
          translation:
              'Mukmin yang kuat lebih baik dan lebih dicintai Allah daripada mukmin yang lemah.',
          source: 'HR. Muslim',
        ),
      ];

  static Hadith getDailyHadith(DateTime date) {
    final dayOfYear = date.difference(DateTime(date.year, 1, 1)).inDays;
    final index = dayOfYear % dailyHadiths.length;
    return dailyHadiths[index];
  }
}
