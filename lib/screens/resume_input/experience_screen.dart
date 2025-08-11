import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import '../../providers/resume_provider.dart';
import '../../models/resume_model.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_text_field.dart';
import 'skills_screen.dart';

class ExperienceScreen extends StatefulWidget {
  const ExperienceScreen({super.key});

  @override
  State<ExperienceScreen> createState() => _ExperienceScreenState();
}

class _ExperienceScreenState extends State<ExperienceScreen> {
  List<Experience> experienceList = [];

  @override
  void initState() {
    super.initState();
    final resumeProvider = Provider.of<ResumeProvider>(context, listen: false);
    experienceList = List.from(resumeProvider.currentResume?.experience ?? []);
    if (experienceList.isEmpty) {
      experienceList.add(_createEmptyExperience());
    }
  }

  Experience _createEmptyExperience() {
    return Experience(
      jobTitle: '',
      company: '',
      startDate: '',
      endDate: '',
      achievements: [''],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Work Experience'),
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
              value: 0.6,
              backgroundColor: Colors.grey[300],
              valueColor: AlwaysStoppedAnimation<Color>(
                Theme.of(context).primaryColor,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Step 3 of 5',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Work Experience',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 30),
            
            // Experience entries
            ...experienceList.asMap().entries.map((entry) {
              int index = entry.key;
              Experience experience = entry.value;
              return _buildExperienceCard(index, experience);
            }).toList(),
            
            const SizedBox(height: 20),
            
            // Add Experience Button
            OutlinedButton.icon(
              onPressed: _addExperience,
              icon: const Icon(Icons.add),
              label: const Text('Add Another Experience'),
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

  Widget _buildExperienceCard(int index, Experience experience) {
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
                  'Experience ${index + 1}',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (experienceList.length > 1)
                  IconButton(
                    onPressed: () => _removeExperience(index),
                    icon: const Icon(Icons.delete_outline, color: Colors.red),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            CustomTextField(
              name: 'jobTitle_$index',
              labelText: 'Job Title',
              initialValue: experience.jobTitle,
              prefixIcon: const Icon(Icons.work_outline),
              validators: [FormBuilderValidators.required()],
              onChanged: (value) {
                experienceList[index] = Experience(
                  jobTitle: value ?? '',
                  company: experience.company,
                  startDate: experience.startDate,
                  endDate: experience.endDate,
                  achievements: experience.achievements,
                  location: experience.location,
                );
              },
            ),
            const SizedBox(height: 16),
            CustomTextField(
              name: 'company_$index',
              labelText: 'Company',
              initialValue: experience.company,
              prefixIcon: const Icon(Icons.business_outlined),
              validators: [FormBuilderValidators.required()],
              onChanged: (value) {
                experienceList[index] = Experience(
                  jobTitle: experience.jobTitle,
                  company: value ?? '',
                  startDate: experience.startDate,
                  endDate: experience.endDate,
                  achievements: experience.achievements,
                  location: experience.location,
                );
              },
            ),
            const SizedBox(height: 16),
            CustomTextField(
              name: 'location_$index',
              labelText: 'Location (Optional)',
              initialValue: experience.location,
              prefixIcon: const Icon(Icons.location_on_outlined),
              onChanged: (value) {
                experienceList[index] = Experience(
                  jobTitle: experience.jobTitle,
                  company: experience.company,
                  startDate: experience.startDate,
                  endDate: experience.endDate,
                  achievements: experience.achievements,
                  location: value,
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
                    initialValue: experience.startDate,
                    prefixIcon: const Icon(Icons.calendar_today_outlined),
                    validators: [FormBuilderValidators.required()],
                    onChanged: (value) {
                      experienceList[index] = Experience(
                        jobTitle: experience.jobTitle,
                        company: experience.company,
                        startDate: value ?? '',
                        endDate: experience.endDate,
                        achievements: experience.achievements,
                        location: experience.location,
                      );
                    },
                  ),