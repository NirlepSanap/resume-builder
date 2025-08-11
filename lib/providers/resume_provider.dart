import 'package:flutter/material.dart';
import '../models/resume_model.dart';
import '../services/storage_service.dart';
import '../services/ai_service.dart';

class ResumeProvider with ChangeNotifier {
  final StorageService _storageService = StorageService();
  final AIService _aiService = AIService();
  
  ResumeModel? _currentResume;
  List<ResumeModel> _savedResumes = [];
  bool _isLoading = false;
  String? _error;

  ResumeModel? get currentResume => _currentResume;
  List<ResumeModel> get savedResumes => _savedResumes;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Initialize empty resume
  void initializeResume(String userId) {
    _currentResume = ResumeModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      userId: userId,
      personalInfo: PersonalInfo(
        fullName: '',
        email: '',
        phone: '',
        address: '',
      ),
      education: [],
      experience: [],
      skills: Skills(
        technical: [],
        soft: [],
        languages: [],
        certifications: [],
      ),
      projects: [],
      templateId: '',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    notifyListeners();
  }

  // Update personal info
  void updatePersonalInfo(PersonalInfo personalInfo) {
    if (_currentResume != null) {
      _currentResume = ResumeModel(
        id: _currentResume!.id,
        userId: _currentResume!.userId,
        personalInfo: personalInfo,
        education: _currentResume!.education,
        experience: _currentResume!.experience,
        skills: _currentResume!.skills,
        projects: _currentResume!.projects,
        templateId: _currentResume!.templateId,
        createdAt: _currentResume!.createdAt,
        updatedAt: DateTime.now(),
      );
      notifyListeners();
    }
  }

  // Update education
  void updateEducation(List<Education> education) {
    if (_currentResume != null) {
      _currentResume = ResumeModel(
        id: _currentResume!.id,
        userId: _currentResume!.userId,
        personalInfo: _currentResume!.personalInfo,
        education: education,
        experience: _currentResume!.experience,
        skills: _currentResume!.skills,
        projects: _currentResume!.projects,
        templateId: _currentResume!.templateId,
        createdAt: _currentResume!.createdAt,
        updatedAt: DateTime.now(),
      );
      notifyListeners();
    }
  }

  // Update experience
  void updateExperience(List<Experience> experience) {
    if (_currentResume != null) {
      _currentResume = ResumeModel(
        id: _currentResume!.id,
        userId: _currentResume!.userId,
        personalInfo: _currentResume!.personalInfo,
        education: _currentResume!.education,
        experience: experience,
        skills: _currentResume!.skills,
        projects: _currentResume!.projects,
        templateId: _currentResume!.templateId,
        createdAt: _currentResume!.createdAt,
        updatedAt: DateTime.now(),
      );
      notifyListeners();
    }
  }

  // Update skills
  void updateSkills(Skills skills) {
    if (_currentResume != null) {
      _currentResume = ResumeModel(
        id: _currentResume!.id,
        userId: _currentResume!.userId,
        personalInfo: _currentResume!.personalInfo,
        education: _currentResume!.education,
        experience: _currentResume!.experience,
        skills: skills,
        projects: _currentResume!.projects,
        templateId: _currentResume!.templateId,
        createdAt: _currentResume!.createdAt,
        updatedAt: DateTime.now(),
      );
      notifyListeners();
    }
  }

  // Update projects
  void updateProjects(List<Project> projects) {
    if (_currentResume != null) {
      _currentResume = ResumeModel(
        id: _currentResume!.id,
        userId: _currentResume!.userId,
        personalInfo: _currentResume!.personalInfo,
        education: _currentResume!.education,
        experience: _currentResume!.experience,
        skills: _currentResume!.skills,
        projects: projects,
        templateId: _currentResume!.templateId,
        createdAt: _currentResume!.createdAt,
        updatedAt: DateTime.now(),
      );
      notifyListeners();
    }
  }

  // Update template
  void updateTemplate(String templateId) {
    if (_currentResume != null) {
      _currentResume = ResumeModel(
        id: _currentResume!.id,
        userId: _currentResume!.userId,
        personalInfo: _currentResume!.personalInfo,
        education: _currentResume!.education,
        experience: _currentResume!.experience,
        skills: _currentResume!.skills,
        projects: _currentResume!.projects,
        templateId: templateId,
        createdAt: _currentResume!.createdAt,
        updatedAt: DateTime.now(),
      );
      notifyListeners();
    }
  }

  // AI Optimization
  Future<void> optimizeResume(String jobDescription) async {
    if (_currentResume == null) return;
    
    _setLoading(true);
    try {
      final optimizedResume = await _aiService.optimizeResume(_currentResume!, jobDescription);
      _currentResume = optimizedResume;
      notifyListeners();
    } catch (e) {
      _setError(e.toString());
    } finally {
      _setLoading(false);
    }
  }

  // Save resume
  Future<void> saveResume() async {
    if (_currentResume == null) return;

    _setLoading(true);
    try {
      await _storageService.saveResume(_currentResume!);
      await loadSavedResumes(_currentResume!.userId);
    } catch (e) {
      _setError(e.toString());
    } finally {
      _setLoading(false);
    }
  }

  // Load saved resumes
  Future<void> loadSavedResumes(String userId) async {
    _setLoading(true);
    try {
      _savedResumes = await _storageService.getUserResumes(userId);
      notifyListeners();
    } catch (e) {
      _setError(e.toString());
    } finally {
      _setLoading(false);
    }
  }

  // Load specific resume
  Future<void> loadResume(String resumeId) async {
    _setLoading(true);
    try {
      _currentResume = await _storageService.getResume(resumeId);
      notifyListeners();
    } catch (e) {
      _setError(e.toString());
    } finally {
      _setLoading(false);
    }
  }

  // Delete resume
  Future<void> deleteResume(String resumeId, String userId) async {
    _setLoading(true);
    try {
      await _storageService.deleteResume(resumeId);
      await loadSavedResumes(userId);
    } catch (e) {
      _setError(e.toString());
    } finally {
      _setLoading(false);
    }
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setError(String error) {
    _error = error;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}