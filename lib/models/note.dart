
class Note {
  late final int id;
  late final String title;
  late final String note;

  // required: constructor bắt buộc phải có giá trị
  Note({required this.id, required this.title, required this.note});

  Map<String, dynamic> toJson() {
    return {'id': id, 'title': title, 'note': note};
  }

  // luôn trả về một thể hiện mới của lớp
  factory Note.fromJson(Map<String, dynamic> map) {
    return Note(id: map['id'], title: map['title'], note: map['note']);
  }
}
