import 'dart:io';
import 'dart:typed_data';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import '../models/resume_model.dart';
import '../models/template_model.dart';

class PDFService {
  // Generate PDF from resume data
  Future<Uint8List> generatePDF(ResumeModel resume, TemplateModel template) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        build: (pw.Context context) {
          return [
            _buildHeader(resume.personalInfo),
            pw.SizedBox(height: 20),
            if (resume.personalInfo.summary != null && resume.personalInfo.summary!.isNotEmpty)
              _buildSection('PROFESSIONAL SUMMARY', [
                pw.Text(resume.personalInfo.summary!, style: const pw.TextStyle(fontSize: 11)),
              ]),
            if (resume.experience.isNotEmpty) _buildExperienceSection(resume.experience),
            if (resume.education.isNotEmpty) _buildEducationSection(resume.education),
            if (resume.skills.technical.isNotEmpty || resume.skills.soft.isNotEmpty)
              _buildSkillsSection(resume.skills),
            if (resume.projects.isNotEmpty) _buildProjectsSection(resume.projects),
          ];
        },
      ),
    );

    return pdf.save();
  }

  // Build header section
  pw.Widget _buildHeader(PersonalInfo personalInfo) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          personalInfo.fullName.toUpperCase(),
          style: pw.TextStyle(
            fontSize: 24,
            fontWeight: pw.FontWeight.bold,
            color: PdfColors.blue800,
          ),
        ),
        pw.SizedBox(height: 8),
        pw.Row(
          children: [
            pw.Text(personalInfo.email, style: const pw.TextStyle(fontSize: 11)),
            pw.Text(' | ', style: const pw.TextStyle(fontSize: 11)),
            pw.Text(personalInfo.phone, style: const pw.TextStyle(fontSize: 11)),
            if (personalInfo.linkedIn != null) ...[
              pw.Text(' | ', style: const pw.TextStyle(fontSize: 11)),
              pw.Text(personalInfo.linkedIn!, style: const pw.TextStyle(fontSize: 11)),
            ],
          ],
        ),
        if (personalInfo.address.isNotEmpty)
          pw.Text(personalInfo.address, style: const pw.TextStyle(fontSize: 11)),
        pw.Divider(thickness: 2, color: PdfColors.blue800),
      ],
    );
  }

  // Build section with title
  pw.Widget _buildSection(String title, List<pw.Widget> content) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          title,
          style: pw.TextStyle(
            fontSize: 14,
            fontWeight: pw.FontWeight.bold,
            color: PdfColors.blue800,
          ),
        ),
        pw.SizedBox(height: 8),
        ...content,
        pw.SizedBox(height: 16),
      ],
    );
  }

  // Build experience section
  pw.Widget _buildExperienceSection(List<Experience> experiences) {
    return _buildSection(
      'PROFESSIONAL EXPERIENCE',
      experiences.map((exp) => pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Text(
                exp.jobTitle,
                style: pw.TextStyle(fontSize: 12, fontWeight: pw.FontWeight.bold),
              ),
              pw.Text(
                '${exp.startDate} - ${exp.endDate}',
                style: const pw.TextStyle(fontSize: 10),
              ),
            ],
          ),
          pw.Text(
            exp.company,
            style: pw.TextStyle(fontSize: 11, fontStyle: pw.FontStyle.italic),
          ),
          pw.SizedBox(height: 4),
          ...exp.achievements.map((achievement) => pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text('• ', style: const pw.TextStyle(fontSize: 11)),
              pw.Expanded(
                child: pw.Text(achievement, style: const pw.TextStyle(fontSize: 11)),
              ),
            ],
          )),
          pw.SizedBox(height: 12),
        ],
      )).toList(),
    );
  }

  // Build education section
  pw.Widget _buildEducationSection(List<Education> education) {
    return _buildSection(
      'EDUCATION',
      education.map((edu) => pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Text(
                edu.degree,
                style: pw.TextStyle(fontSize: 12, fontWeight: pw.FontWeight.bold),
              ),
              pw.Text(
                '${edu.startDate} - ${edu.endDate}',
                style: const pw.TextStyle(fontSize: 10),
              ),
            ],
          ),
          pw.Text(
            edu.institution,
            style: pw.TextStyle(fontSize: 11, fontStyle: pw.FontStyle.italic),
          ),
          if (edu.gpa != null)
            pw.Text('GPA: ${edu.gpa}', style: const pw.TextStyle(fontSize: 10)),
          pw.SizedBox(height: 8),
        ],
      )).toList(),
    );
  }

  // Build skills section
  pw.Widget _buildSkillsSection(Skills skills) {
    return _buildSection('SKILLS', [
      if (skills.technical.isNotEmpty) ...[
        pw.Text('Technical Skills:', style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold)),
        pw.Text(skills.technical.join(' • '), style: const pw.TextStyle(fontSize: 11)),
        pw.SizedBox(height: 4),
      ],
      if (skills.soft.isNotEmpty) ...[
        pw.Text('Soft Skills:', style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold)),
        pw.Text(skills.soft.join(' • '), style: const pw.TextStyle(fontSize: 11)),
        pw.SizedBox(height: 4),
      ],
      if (skills.languages.isNotEmpty) ...[
        pw.Text('Languages:', style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold)),
        pw.Text(skills.languages.join(' • '), style: const pw.TextStyle(fontSize: 11)),
      ],
    ]);
  }

  // Build projects section
  pw.Widget _buildProjectsSection(List<Project> projects) {
    return _buildSection(
      'PROJECTS',
      projects.map((project) => pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            project.title,
            style: pw.TextStyle(fontSize: 12, fontWeight: pw.FontWeight.bold),
          ),
          pw.Text(project.description, style: const pw.TextStyle(fontSize: 11)),
          pw.Text('Technologies: ${project.technologies.join(', ')}',
              style: const pw.TextStyle(fontSize: 10)),
          pw.SizedBox(height: 8),
        ],
      )).toList(),
    );
  }

  // Save PDF to device
  Future<String> savePDF(Uint8List pdfData, String filename) async {
    final directory = await getApplicationDocumentsDirectory();
    final file = File('${directory.path}/$filename.pdf');
    await file.writeAsBytes(pdfData);
    return file.path;
  }

  // Share PDF
  Future<void> sharePDF(Uint8List pdfData, String filename) async {
    final directory = await getTemporaryDirectory();
    final file = File('${directory.path}/$filename.pdf');
    await file.writeAsBytes(pdfData);
    
    await Share.shareXFiles([XFile(file.path)], text: 'My Resume - $filename');
  }

  // Print PDF
  Future<void> printPDF(Uint8List pdfData) async {
    await Printing.layoutPdf(onLayout: (PdfPageFormat format) async => pdfData);
  }
}