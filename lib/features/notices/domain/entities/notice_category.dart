/// Categories supported by the notice board.
enum NoticeCategory {
  classes,
  exams,
  general,
  events,
  fees;

  static NoticeCategory fromWire(String value) {
    return switch (value.toLowerCase()) {
      'classes' => NoticeCategory.classes,
      'exams' => NoticeCategory.exams,
      'events' => NoticeCategory.events,
      'fees' => NoticeCategory.fees,
      _ => NoticeCategory.general,
    };
  }

  String get translationKey => switch (this) {
    NoticeCategory.classes => 'category_classes',
    NoticeCategory.exams => 'category_exams',
    NoticeCategory.general => 'category_general',
    NoticeCategory.events => 'category_events',
    NoticeCategory.fees => 'category_fees',
  };
}
