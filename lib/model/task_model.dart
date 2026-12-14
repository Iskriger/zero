class TASK {
    final int? id;
    final String title;
    final String subtitle;
    final int createdAt;

    TASK({
        this.id, 
        required this.title,
        required this.subtitle,
        required this.createdAt,
    });

    Map<String, dynamic> toMap() => {
        'id': id,
        'title':title,
        'subtitle':subtitle,
        'created_at':createdAt,
    };

    factory TASK.fromMap(Map<String, dynamic> map) => TASK(
        id: map['id'] as int?,
        title: map['title'] as String,
        subtitle: map['subtitle'] as String,
        createdAt: map['created_at'] as int,
    );

  String? get content => null;

    TASK copyWith({int? id, String? title, String? description, int? createdAt, int? updatedAt}) {
        return TASK(
            id: id ?? this.id,
            title: title ?? this.title,
            subtitle: subtitle,
            createdAt: createdAt ?? this.createdAt,
        );
    }
}