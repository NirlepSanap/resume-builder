import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import '../models/resume_model.dart';
import '../models/template_model.dart';

class StorageService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;

  // Save resume to Firestore
  Future<void> saveResume(ResumeModel resume) async {
    try {
      await _firestore
          .collection('resumes')
          .doc(resume.id)
          .set(resume.toMap());
    } catch (e) {
      throw Exception('Failed to save resume: $e');
    }
  }

  // Get user's resumes
  Future<List<ResumeModel>> getUserResumes(String userId) async {
    try {
      final querySnapshot = await _firestore
          .collection('resumes')
          .where('userId', isEqualTo: userId)
          .orderBy('updatedAt', descending: true)
          .get();

      return querySnapshot.docs
          .map((doc) => ResumeModel.fromMap(doc.data()))
          .toList();
    } catch (e) {
      throw Exception('Failed to load resumes: $e');
    }
  }

  // Get specific resume
  Future<ResumeModel?> getResume(String resumeId) async {
    try {
      final docSnapshot = await _firestore
          .collection('resumes')
          .doc(resumeId)
          .get();

      if (docSnapshot.exists) {
        return ResumeModel.fromMap(docSnapshot.data()!);
      }
      return null;
    } catch (e) {
      throw Exception('Failed to load resume: $e');
    }
  }

  // Delete resume
  Future<void> deleteResume(String resumeId) async {
    try {
      await _firestore.collection('resumes').doc(resumeId).delete();
    } catch (e) {
      throw Exception('Failed to delete resume: $e');
    }
  }

  // Get templates
  Future<List<TemplateModel>> getTemplates() async {
    try {
      final querySnapshot = await _firestore
          .collection('templates')
          .orderBy('name')
          .get();

      return querySnapshot.docs
          .map((doc) => TemplateModel.fromMap(doc.data()))
          .toList();
    } catch (e) {
      // Return default templates if Firestore fails
      return _getDefaultTemplates();
    }
  }

  // Get default templates (fallback)
  List<TemplateModel> _getDefaultTemplates() {
    return [
      TemplateModel(
        id: '1',
        name: 'Modern Professional',
        description: 'Clean and modern design perfect for tech roles',
        previewImage: 'assets/templates/modern_preview.png',
        category: 'Professional',
        isPremium: false,
        layout: {'type': 'modern', 'color': 'blue'},
      ),
      TemplateModel(
        id: '2',
        name: 'Executive',
        description: 'Elegant template for senior positions',
        previewImage: 'assets/templates/executive_preview.png',
        category: 'Executive',
        isPremium: true,
        layout: {'type': 'executive', 'color': 'black'},
      ),
      TemplateModel(
        id: '3',
        name: 'Creative',
        description: 'Bold design for creative professionals',
        previewImage: 'assets/templates/creative_preview.png',
        category: 'Creative',
        isPremium: false,
        layout: {'type': 'creative', 'color': 'purple'},
      ),
    ];
  }

  // Upload file to Firebase Storage
  Future<String> uploadFile(String path, List<int> data) async {
    try {
      final ref = _storage.ref().child(path);
      await ref.putData(data);
      return await ref.getDownloadURL();
    } catch (e) {
      throw Exception('Failed to upload file: $e');
    }
  }
}