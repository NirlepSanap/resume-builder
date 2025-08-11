import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import '../../providers/resume_provider.dart';
import '../../models/resume_model.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_text_field.dart';
import 'experience_screen.dart';

class EducationScreen extends StatefulWidget {
  const EducationScreen({super.key});

  @override
  State<EducationScreen> createState() => _EducationScreenState();
}

class _EducationScreenState extends State<EducationScreen> {
  List<Education> educationList = [];

  @override
  void initState() {
    super.initState();
    final resumeProvider = Provider.of<ResumeProvider>(context, listen: false);
    educationList = List.from(resumeProvider.currentResume?.education ?? []);
    if (educationList.isEmpty) {
      educationList.add(_createEmptyEducation());
    }
  }

  Education _createEmptyEducation() {
    return Education(
      degree: '',
      institution: '',
      startDate: '',
      endDate: '',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Education'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Progress indicator
            LinearProgressIndicator(
              value: 0.4,
              backgroundColor: Colors.grey[300],
              valueColor: AlwaysStoppedAnimation<Color>(
                Theme.of(context).primaryColor,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Step 2 of 5',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Education Background',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 30),
            
            // Education entries
            ...educationList.asMap().entries.map((entry) {
              int index = entry.key;
              Education education = entry.value;
              return _buildEducationCard(index, education);
            }).toList(),
            
            const SizedBox(height: 20),
            
            // Add Education Button
            OutlinedButton.icon(
              onPressed: _addEducation,
              icon: const Icon(Icons.add),
              label: const Text('Add Another Education'),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
            
            const SizedBox(height: 40),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Back'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  flex: 2,
                  child: Consumer<ResumeProvider>(
                    builder: (context, resumeProvider, child) {
                      return CustomButton(
                        text: 'Continue',
                        onPressed: () => _saveAndContinue(resumeProvider),
                      );
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEducationCard(int index, Education education) {
    return Card(
      margin: const EdgeInsets.only(bottom: 20),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Education ${index + 1}',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (educationList.length > 1)
                  IconButton(
                    onPressed: () => _removeEducation(index),
                    icon: const Icon(Icons.delete_outline, color: Colors.red),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            CustomTextField(
              name: 'degree_$index',
              labelText: 'Degree/Program',
              initialValue: education.degree,
              prefixIcon: const Icon(Icons.school_outlined),
              validators: [FormBuilderValidators.required()],
              onChanged: (value) {
                educationList[index] = Education(
                  degree: value ?? '',
                  institution: education.institution,
                  startDate: education.startDate,
                  endDate: education.endDate,
                  gpa: education.gpa,
                  description: education.description,
                );
              },
            ),
            const SizedBox(height: 16),
            CustomTextField(
              name: 'institution_$index',
              labelText: 'Institution',
              initialValue: education.institution,
              prefixIcon: const Icon(Icons.business_outlined),
              validators: [FormBuilderValidators.required()],
              onChanged: (value) {
                educationList[index] = Education(
                  degree: education.degree,
                  institution: value ?? '',
                  startDate: education.startDate,
                  endDate: education.endDate,
                  gpa: education.gpa,
                  description: education.description,
                );
              },
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: CustomTextField(
                    name: 'startDate_$index',
                    labelText: 'Start Date',
                    initialValue: education.startDate,
                    prefixIcon: const Icon(Icons.calendar_today_outlined),
                    validators: [FormBuilderValidators.required()],
                    onChanged: (value) {
                      educationList[index] = Education(
                        degree: education.degree,
                        institution: education.institution,
                        startDate: value ?? '',
                        endDate: education.endDate,
                        gpa: education.gpa,
                        description: education.description,
                      );
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: CustomTextField(
                    name: 'endDate_$index',
                    labelText: 'End Date',
                    initialValue: education.endDate,
                    prefixIcon: const Icon(Icons.calendar_today_outlined),
                    validators: [FormBuilderValidators.required()],
                    onChanged: (value) {
                      educationList[index] = Education(
                        degree: education.degree,
                        institution: education.institution,
                        startDate: education.startDate,
                        endDate: value ?? '',
                        gpa: education.gpa,
                        description: education.description,
                      );
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            CustomTextField(
              name: 'gpa_$index',
              labelText: 'GPA (Optional)',
              initialValue: education.gpa?.toString(),
              keyboardType: TextInputType.number,
              prefixIcon: const Icon(Icons.grade_outlined),
              onChanged: (value) {
                educationList[index] = Education(
                  degree: education.degree,
                  institution: education.institution,
                  startDate: education.startDate,
                  endDate: education.endDate,
                  gpa: double.tryParse(value ?? ''),
                  description: education.description,
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void _addEducation() {
    setState(() {
      educationList.add(_createEmptyEducation());
    });
  }

  void _removeEducation(int index) {
    setState(() {
      educationList.removeAt(index);
    });
  }

  void _saveAndContinue(ResumeProvider resumeProvider) {
    // Validate that at least one education entry has required fields
    bool hasValidEducation = educationList.any((edu) => 
        edu.degree.isNotEmpty && edu.institution.isNotEmpty);
    
    if (!hasValidEducation) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please add at least one education entry')),
      );
      return;
    }
    
    // Filter out empty education entries
    final validEducation = educationList.where((edu) => 
        edu.degree.isNotEmpty && edu.institution.isNotEmpty).toList();
    
    resumeProvider.updateEducation(validEducation);
    
    Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => const ExperienceScreen()),
    );
  }
}