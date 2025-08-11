import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import '../../providers/resume_provider.dart';
import '../../models/resume_model.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_text_field.dart';
import 'education_screen.dart';

class PersonalInfoScreen extends StatefulWidget {
  const PersonalInfoScreen({super.key});

  @override
  State<PersonalInfoScreen> createState() => _PersonalInfoScreenState();
}

class _PersonalInfoScreenState extends State<PersonalInfoScreen> {
  final _formKey = GlobalKey<FormBuilderState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Personal Information'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Consumer<ResumeProvider>(
        builder: (context, resumeProvider, child) {
          final personalInfo = resumeProvider.currentResume?.personalInfo;
          
          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Progress indicator
                LinearProgressIndicator(
                  value: 0.2,
                  backgroundColor: Colors.grey[300],
                  valueColor: AlwaysStoppedAnimation<Color>(
                    Theme.of(context).primaryColor,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Step 1 of 5',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Tell us about yourself',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 30),
                
                FormBuilder(
                  key: _formKey,
                  child: Column(
                    children: [
                      CustomTextField(
                        name: 'fullName',
                        labelText: 'Full Name',
                        initialValue: personalInfo?.fullName,
                        prefixIcon: const Icon(Icons.person_outlined),
                        validators: [FormBuilderValidators.required()],
                      ),
                      const SizedBox(height: 16),
                      CustomTextField(
                        name: 'email',
                        labelText: 'Email Address',
                        initialValue: personalInfo?.email,
                        keyboardType: TextInputType.emailAddress,
                        prefixIcon: const Icon(Icons.email_outlined),
                        validators: [
                          FormBuilderValidators.required(),
                          FormBuilderValidators.email(),
                        ],
                      ),
                      const SizedBox(height: 16),
                      CustomTextField(
                        name: 'phone',
                        labelText: 'Phone Number',
                        initialValue: personalInfo?.phone,
                        keyboardType: TextInputType.phone,
                        prefixIcon: const Icon(Icons.phone_outlined),
                        validators: [FormBuilderValidators.required()],
                      ),
                      const SizedBox(height: 16),
                      CustomTextField(
                        name: 'address',
                        labelText: 'Address',
                        initialValue: personalInfo?.address,
                        prefixIcon: const Icon(Icons.location_on_outlined),
                        validators: [FormBuilderValidators.required()],
                      ),
                      const SizedBox(height: 16),
                      CustomTextField(
                        name: 'linkedIn',
                        labelText: 'LinkedIn Profile (Optional)',
                        initialValue: personalInfo?.linkedIn,
                        keyboardType: TextInputType.url,
                        prefixIcon: const Icon(Icons.link_outlined),
                      ),
                      const SizedBox(height: 16),
                      CustomTextField(
                        name: 'portfolio',
                        labelText: 'Portfolio/Website (Optional)',
                        initialValue: personalInfo?.portfolio,
                        keyboardType: TextInputType.url,
                        prefixIcon: const Icon(Icons.web_outlined),
                      ),
                      const SizedBox(height: 16),
                      FormBuilderTextField(
                        name: 'summary',
                        initialValue: personalInfo?.summary,
                        decoration: const InputDecoration(
                          labelText: 'Professional Summary (Optional)',
                          hintText: 'Brief summary of your professional background...',
                          prefixIcon: Icon(Icons.description_outlined),
                          border: OutlineInputBorder(),
                        ),
                        maxLines: 4,
                        maxLength: 500,
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 40),
                CustomButton(
                  text: 'Continue',
                  onPressed: () => _saveAndContinue(resumeProvider),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _saveAndContinue(ResumeProvider resumeProvider) {
    if (_formKey.currentState!.saveAndValidate()) {
      final formData = _formKey.currentState!.value;
      
      final personalInfo = PersonalInfo(
        fullName: formData['fullName'] ?? '',
        email: formData['email'] ?? '',
        phone: formData['phone'] ?? '',
        address: formData['address'] ?? '',
        linkedIn: formData['linkedIn'],
        portfolio: formData['portfolio'],
        summary: formData['summary'],
      );
      
      resumeProvider.updatePersonalInfo(personalInfo);
      
      Navigator.of(context).push(
        MaterialPageRoute(builder: (context) => const EducationScreen()),
      );
    }
  }
}