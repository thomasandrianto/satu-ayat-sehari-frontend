class DailyVerse {
  final String id;
  final DateTime devotionDate;

  final String book;
  final int chapter;

  final int verseStart;
  final int? verseEnd;

  final String verseTextEn;
  final String verseTextId;

  final String devotionTitle;
  final String devotionText;

  final String theme;

  DailyVerse({
    required this.id,
    required this.devotionDate,
    required this.book,
    required this.chapter,
    required this.verseStart,
    this.verseEnd,
    required this.verseTextEn,
    required this.verseTextId,
    required this.devotionTitle,
    required this.devotionText,
    required this.theme,
  });

  factory DailyVerse.fromJson(Map<String, dynamic> json) {
    return DailyVerse.fromMap(json);
  }

  factory DailyVerse.fromMap(Map<String, dynamic> map) {
    return DailyVerse(
      id: map['id'].toString(),
      devotionDate: DateTime.parse(
        map['devotion_date'],
      ),
      book: map['book'] ?? '',
      chapter: int.parse(
        map['chapter'].toString(),
      ),
      verseStart: int.parse(
        map['verse_start'].toString(),
      ),
      verseEnd: map['verse_end'] != null
          ? int.parse(
              map['verse_end'].toString(),
            )
          : null,
      verseTextEn: map['verse_text_en'] ?? '',
      verseTextId: map['verse_text_id'] ?? '',
      devotionTitle: map['devotion_title'] ?? '',
      devotionText: map['devotion_text'] ?? '',
      theme: map['theme'] ?? '',
    );
  }

  String get reference {
    if (verseEnd != null && verseEnd != verseStart) {
      return '$book $chapter:$verseStart-$verseEnd';
    }

    return '$book $chapter:$verseStart';
  }
}
