import 'package:elefatordummyapp/halaman_add/widgets/date_field_widget.dart';
import 'package:elefatordummyapp/halaman_add/widgets/description_field_widget.dart';
import 'package:elefatordummyapp/halaman_add/widgets/dropdown_field_widget.dart';
import 'package:elefatordummyapp/halaman_add/widgets/logo_section_widget.dart';
import 'package:elefatordummyapp/halaman_add/widgets/project_name_field_widget.dart';
import 'package:flutter/material.dart';

class AddProjectPage extends StatelessWidget {
  const AddProjectPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          'Add Project',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: 24.0,
                vertical: 16.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const DropdownFieldWidget(
                    label: 'Task Group',
                    value: 'Work',
                    icon: Icons.work,
                  ),
                  const SizedBox(height: 16),
                  const ProjectNameFieldWidget(),
                  const SizedBox(height: 16),
                  const DescriptionFieldWidget(),
                  const SizedBox(height: 16),
                  const DateFieldWidget(
                    label: 'Start Date',
                    hintText: '01 May, 2022',
                  ),
                  const SizedBox(height: 16),
                  const DateFieldWidget(
                    label: 'End Date',
                    hintText: '30 June, 2022',
                    isHighlighted: true,
                  ),
                  const SizedBox(height: 16),
                  const LogoSectionWidget(),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 24.0,
              vertical: 16.0,
            ),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF673AB7),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  shadowColor: const Color(0xFF673AB7).withOpacity(0.5),
                  elevation: 10,
                ),
                child: const Text(
                  'Add Project',
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}