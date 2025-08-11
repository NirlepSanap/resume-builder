class ResumeModel {
  final String id;
  final String userId;
  final PersonalInfo personalInfo;
  final List<Education> education;
  final List<Experience> experience;
  final Skills skills;
  final List<Project> projects;
  final String templateId;
  final DateTime createdAt;
  final DateTime updatedAt;

  ResumeModel({
    required this.id,
    required this.userId,
    required this.personalInfo,
    required this.education,
    required this.experience,
    required this.skills,
    required this.projects,
    required this.templateId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ResumeModel.fromMap(Map<String, dynamic> map) {
    return ResumeModel(
      id: map['id'] ?? '',
      userId: map['userId'] ?? '',
      personalInfo: PersonalInfo.fromMap(map['personalInfo']),
      education: List<Education>.from(
        map['education']?.map((x) => Education.fromMap(x)) ?? [],
      ),
      experience: List<Experience>.from(
        map['experience']?.map((x) => Experience.fromMap(x)) ?? [],
      ),
      skills: Skills.fromMap(map['skills']),
      projects: List<Project>.from(
        map['projects']?.map((x) => Project.fromMap(x)) ?? [],
      ),
      templateId: map['templateId'] ?? '',
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt']),
      updatedAt: DateTime.fromMillisecondsSinceEpoch(map['updatedAt']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'personalInfo': personalInfo.toMap(),
      'education': education.map((x) => x.toMap()).toList(),
      'experience': experience.map((x) => x.toMap()).toList(),
      'skills': skills.toMap(),
      'projects': projects.map((x) => x.toMap()).toList(),
      'templateId': templateId,
      'createdAt': createdAt.millisecondsSinceEpoch,
      'updatedAt': updatedAt.millisecondsSinceEpoch,
    };
  }
}

class PersonalInfo {
  final String fullName;
  final String email;
  final String phone;
  final String address;
  final String? linkedIn;
  final String? portfolio;
  final String? summary;

  PersonalInfo({
    required this.fullName,
    required this.email,
    required this.phone,
    required this.address,
    this.linkedIn,
    this.portfolio,
    this.summary,
  });

  factory PersonalInfo.fromMap(Map<String, dynamic> map) {
    return PersonalInfo(
      fullName: map['fullName'] ?? '',
      email: map['email'] ?? '',
      phone: map['phone'] ?? '',
      address: map['address'] ?? '',
      linkedIn: map['linkedIn'],
      portfolio: map['portfolio'],
      summary: map['summary'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'fullName': fullName,
      'email': email,
      'phone': phone,
      'address': address,
      'linkedIn': linkedIn,
      'portfolio': portfolio,
      'summary': summary,
    };
  }
}

class Education {
  final String degree;
  final String institution;
  final String startDate;
  final String endDate;
  final double? gpa;
  final String? description;

  Education({
    required this.degree,
    required this.institution,
    required this.startDate,
    required this.endDate,
    this.gpa,
    this.description,
  });

  factory Education.fromMap(Map<String, dynamic> map) {
    return Education(
      degree: map['degree'] ?? '',
      institution: map['institution'] ?? '',
      startDate: map['startDate'] ?? '',
      endDate: map['endDate'] ?? '',
      gpa: map['gpa']?.toDouble(),
      description: map['description'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'degree': degree,
      'institution': institution,
      'startDate': startDate,
      'endDate': endDate,
      'gpa': gpa,
      'description': description,
    };
  }
}

class Experience {
  final String jobTitle;
  final String company;
  final String startDate;
  final String endDate;
  final List<String> achievements;
  final String? location;

  Experience({
    required this.jobTitle,
    required this.company,
    required this.startDate,
    required this.endDate,
    required this.achievements,
    this.location,
  });

  factory Experience.fromMap(Map<String, dynamic> map) {
    return Experience(
      jobTitle: map['jobTitle'] ?? '',
      company: map['company'] ?? '',
      startDate: map['startDate'] ?? '',
      endDate: map['endDate'] ?? '',
      achievements: List<String>.from(map['achievements'] ?? []),
      location: map['location'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'jobTitle': jobTitle,
      'company': company,
      'startDate': startDate,
      'endDate': endDate,
      'achievements': achievements,
      'location': location,
    };
  }
}

class Skills {
  final List<String> technical;
  final List<String> soft;
  final List<String> languages;
  final List<String> certifications;

  Skills({
    required this.technical,
    required this.soft,
    required this.languages,
    required this.certifications,
  });

  factory Skills.fromMap(Map<String, dynamic> map) {
    return Skills(
      technical: List<String>.from(map['technical'] ?? []),
      soft: List<String>.from(map['soft'] ?? []),
      languages: List<String>.from(map['languages'] ?? []),
      certifications: List<String>.from(map['certifications'] ?? []),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'technical': technical,
      'soft': soft,
      'languages': languages,
      'certifications': certifications,
    };
  }
}

class Project {
  final String title;
  final String description;
  final List<String> technologies;
  final String? link;
  final String? github;
  final String startDate;
  final String endDate;

  Project({
    required this.title,
    required this.description,
    required this.technologies,
    this.link,
    this.github,
    required this.startDate,
    required this.endDate,
  });

  factory Project.fromMap(Map<String, dynamic> map) {
    return Project(
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      technologies: List<String>.from(map['technologies'] ?? []),
      link: map['link'],
      github: map['github'],
      startDate: map['startDate'] ?? '',
      endDate: map['endDate'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'technologies': technologies,
      'link': link,
      'github': github,
      'startDate': startDate,
      'endDate': endDate,
    };
  }
}
