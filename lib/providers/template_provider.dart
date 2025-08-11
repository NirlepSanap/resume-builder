import 'package:flutter/material.dart';
import '../models/template_model.dart';
import '../services/storage_service.dart';

class TemplateProvider with ChangeNotifier {
  final StorageService _storageService = StorageService();
  
  List<TemplateModel> _templates = [];
  TemplateModel? _selectedTemplate;
  bool _isLoading = false;
  String? _error;

  List<TemplateModel> get templates => _templates;
  TemplateModel? get selectedTemplate => _selectedTemplate;
  bool get isLoading => _isLoading;
  String? get error => _error;

  List<TemplateModel> get freeTemplates => 
      _templates.where((template) => !template.isPremium).toList();
  
  List<TemplateModel> get premiumTemplates => 
      _templates.where((template) => template.isPremium).toList();

  // Load templates
  Future<void> loadTemplates() async {
    _setLoading(true);
    try {
      _templates = await _storageService.getTemplates();
      notifyListeners();
    } catch (e) {
      _setError(e.toString());
    } finally {
      _setLoading(false);
    }
  }

  // Select template
  void selectTemplate(TemplateModel template) {
    _selectedTemplate = template;
    notifyListeners();
  }

  // Get templates by category
  List<TemplateModel> getTemplatesByCategory(String category) {
    return _templates.where((template) => template.category == category).toList();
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