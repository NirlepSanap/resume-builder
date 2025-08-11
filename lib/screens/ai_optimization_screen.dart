import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/resume_provider.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/loading_widget.dart';
import 'template_selection_screen.dart';

class AIOptimizationScreen extends StatefulWidget {
  const AIOptimizationScreen({super.key});

  @override
  State<AIOptimizationScreen> createState() => _AIOptimizationScreenState();
}

class _AIOptimizationScreenState extends State<AIOptimizationScreen> {
  final TextEditingController _jobDescriptionController = TextEditingController();
  bool _isOptimizing = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Optimization'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Consumer<ResumeProvider>(
        builder: (context, resumeProvider, child) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Header
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Theme.of(context).primaryColor.withOpacity(0.1),
                        Theme.of(context).primaryColor.withOpacity(0.05),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      Icon(
                        Icons.auto_awesome,
                        size: 60,
                        color: Theme.of(context).primaryColor,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'AI-Powered Optimization',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Let AI optimize your resume for specific job descriptions to pass ATS systems',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.grey[600],
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 30),
                
                // Job Description Input
                Text(
                  'Job Description',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Paste the job description you want to apply for, and our AI will optimize your resume accordingly.',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 16),
                
                TextField(
                  controller: _jobDescriptionController,
                  decoration: const InputDecoration(
                    hintText: 'Paste the job description here...',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.work_outline),
                  ),
                  maxLines: 8,
                  maxLength: 2000,
                ),
                
                const SizedBox(height: 24),
                
                // Optimization Features
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'What AI Optimization Includes:',
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        _buildFeatureItem(
                          Icons.search,
                          'Keyword Optimization',
                          'Identify and include relevant keywords from the job posting',
                        ),
                        _buildFeatureItem(
                          Icons.edit,
                          'Content Enhancement',
                          'Rewrite bullet points for maximum ATS readability',
                        ),
                        _buildFeatureItem(
                          Icons.analytics,
                          'Skills Matching',
                          'Highlight skills that match the job requirements',
                        ),
                        _buildFeatureItem(
                          Icons.psychology,
                          'Smart Summary',
                          'Generate a targeted professional summary',
                        ),
                      ],
                    ),
                  ),
                ),
                
                const SizedBox(height: 30),
                
                // Action Buttons
                if (_isOptimizing || resumeProvider.isLoading)
                  const LoadingWidget(message: 'Optimizing your resume with AI...')
                else
                  Column(
                    children: [
                      CustomButton(
                        text: 'Optimize with AI',
                        onPressed: _jobDescriptionController.text.trim().isNotEmpty
                            ? () => _optimizeResume(resumeProvider)
                            : null,
                        icon: Icons.auto_awesome,
                      ),
                      const SizedBox(height: 12),
                      TextButton(
                        onPressed: () => _skipOptimization(),
                        child: const Text('Skip Optimization'),
                      ),
                    ],
                  ),
                
                if (resumeProvider.error != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 16),
                    child: Card(
                      color: Colors.red.shade50,
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          children: [
                            Icon(Icons.error_outline, color: Colors.red.shade700),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                resumeProvider.error!,
                                style: TextStyle(color: Colors.red.shade700),
                              ),
                            ),
                            TextButton(
                              onPressed: () => resumeProvider.clearError(),
                              child: const Text('Dismiss'),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildFeatureItem(IconData icon, String title, String description) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, color: Theme.of(context).primaryColor, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  description,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),