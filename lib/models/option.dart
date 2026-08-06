import 'package:uuid/uuid.dart';

final uuid = Uuid();

class Option {
  Option({required this.text}) : id = Uuid().v4();

  String text;
  String id;
}
