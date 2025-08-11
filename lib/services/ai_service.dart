import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/resume_model.dart';
import '../utils/constants.dart';

class AIService {
  final String _baseUrl = AppConstants.aiApiBaseUrl;
  final String _apiKey = AppConstants.openaiApiKey;

  // Optimize resume based on job description
  Future<ResumeModel> optimizeResume(ResumeModel resume, String jobDescription) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/optimize'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_apiKey',
        },
        body: jsonEncode({
          'resume': resume.toMap(),
          'jobDescription': jobDescription,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return ResumeModel.fromMap(data['optimizedResume']);
      } else {
        throw Exception('Failed to optimize resume: ${response.body}');
      }
    } catch (e) {
      throw Exception('AI service error: $e');
    }
  }

  // Optimize experience bullets
  Future<List<String>> optimizeBulletPoints(List<String> bullets, String jobDescription) async {
    try {
      final response = await http.post(
        Uri.parse('https://api.openai.com/v1/chat/completions'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_apiKey',
        },
        body: jsonEncode({
          'model': 'gpt-3.5-turbo',
          'messages': [
            {
              'role': 'system',
              'content': 'You are an expert resume writer. Optimize the following bullet points to be ATS-friendly and tailored to the job description. Use action verbs, quantify achievements, and include relevant keywords.',
            },
            {
              'role': 'user',
              'content': 'Job Description: $jobDescription\n\nBullet Points: ${bullets.join('\n')}\n\nOptimize these bullet points:',
            }
          ],
          'max_tokens': 1000,
          'temperature': 0.7,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final optimizedText = data['choices'][0]['message']['content'];
        return optimizedText.split('\n').where((line) => line.trim().isNotEmpty).toList();
      } else {
        throw Exception('Failed to optimize bullet points');
      }
    } catch (e) {
      throw Exception('AI service error: $e');
    }
  }

  // Generate summary
  Future<String> generateSummary(ResumeModel resume, String jobDescription) async {
    try {
      final response = await http.post(
        Uri.parse('https://api.openai.com/v1/chat/completions'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_apiKey',
        },
        body: jsonEncode({
          'model': 'gpt-3.5-turbo',
          'messages': [
            {
              'role': 'system',
              'content': 'You are an expert resume writer. Generate a compelling professional summary that highlights the candidate\'s relevant experience and skills for the target job.',
            },
            {
              'role': 'user',
              'content': 'Job Description: $jobDescription\n\nCandidate Info:\nName: ${resume.personalInfo.fullName}\nExperience: ${resume.experience.map((e) => '${e.jobTitle} at ${e.company}').join(', ')}\nSkills: ${resume.skills.technical.join(', ')}\n\nGenerate a professional summary (2-3 sentences):',
            }
          ],
          'max_tokens': 200,
          'temperature': 0.7,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['choices'][0]['message']['content'].trim();
      } else {
        throw Exception('Failed to generate summary');
      }
    } catch (e) {
      throw Exception('AI service error: $e');
    }
  }

  // Extract keywords from job description
  Future<List<String>> extractKeywords(String jobDescription) async {
    try {
      final response = await http.post(
        Uri.parse('https://api.openai.com/v1/chat/completions'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_apiKey',
        },
        body: jsonEncode({
          'model': 'gpt-3.5-turbo',
          'messages': [
            {
              'role': 'system',
              'content': 'Extract the most important keywords and skills from the job description. Return them as a comma-separated list.',
            },
            {
              'role': 'user',
              'content': jobDescription,
            }
          ],
          'max_tokens': 300,
          'temperature': 0.3,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final keywordsText = data['choices'][0]['message']['content'];
        return keywordsText.split(',').map((k) => k.trim()).where((k) => k.isNotEmpty).toList();
      } else {
        throw Exception('Failed to extract keywords');
      }
    } catch (e) {
      throw Exception('AI service error: $e');
    }
  }
}