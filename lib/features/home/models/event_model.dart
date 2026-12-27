import 'package:evently_app/l10n/app_localizations.dart';
import 'package:intl/intl.dart';

class EventModel {
  final String id;
  final String title;
  final String description;
  final String bgImageLight;
  final String bgImageDark;
  final DateTime date;
  final String category;
  final bool isFavorite;

  const EventModel({
    required this.id,
    required this.title,
    required this.description,
    required this.bgImageLight,
    required this.bgImageDark,
    required this.date,
    required this.category,
    this.isFavorite = false,
  });

  int get day => date.day;

  String getMonth(String locale) {
    return DateFormat('MMM', locale).format(date);
  }

  String localizedTitle(AppLocalizations l) {
    switch (id) {
      case '1':
        return l.birthdayEventTitle;
      case '2':
        return l.meetingEventTitle;
      case '3':
        return l.exhibitionEventTitle;
      case '4':
        return l.holidayEventTitle;
      case '5':
        return l.sportsEventTitle;
      case '6':
        return l.gamingEventTitle;
      case '7':
        return l.workshopEventTitle;
      case '8':
        return l.bookClubEventTitle;
      default:
        return title;
    }
  }

  String localizedDescription(AppLocalizations l) {
    switch (id) {
      case '1':
        return l.birthdayEventDescription;
      case '2':
        return l.meetingEventDescription;
      case '3':
        return l.exhibitionEventDescription;
      case '4':
        return l.holidayEventDescription;
      case '5':
        return l.sportsEventDescription;
      case '6':
        return l.gamingEventDescription;
      case '7':
        return l.workshopEventDescription;
      case '8':
        return l.bookClubEventDescription;
      default:
        return description;
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'bgImageLight': bgImageLight,
      'bgImageDark': bgImageDark,
      'date': date.toIso8601String(),
      'category': category,
      'isFavorite': isFavorite,
    };
  }

  factory EventModel.fromJson(Map<String, dynamic> json) {
    return EventModel(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      bgImageLight: json['bgImageLight'] as String,
      bgImageDark: json['bgImageDark'] as String,
      date: DateTime.parse(json['date'] as String),
      category: json['category'] as String,
      isFavorite: (json['isFavorite'] as bool?) ?? false,
    );
  }

  EventModel copyWith({
    String? id,
    String? title,
    String? description,
    String? bgImageLight,
    String? bgImageDark,
    DateTime? date,
    String? category,
    bool? isFavorite,
  }) {
    return EventModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      bgImageLight: bgImageLight ?? this.bgImageLight,
      bgImageDark: bgImageDark ?? this.bgImageDark,
      date: date ?? this.date,
      category: category ?? this.category,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}
