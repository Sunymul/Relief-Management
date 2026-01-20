import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:io';
import 'package:relief_app/models/request_model.dart';
import 'package:relief_app/models/user_model.dart';
import 'package:relief_app/services/firestore_service.dart';
import 'package:relief_app/services/storage_service.dart';

class CreateRequestScreen extends StatefulWidget {
  const CreateRequestScreen({super.key});

  @override
  State<CreateRequestScreen> createState() => _CreateRequestScreenState();
}

class _CreateRequestScreenState extends State<CreateRequestScreen> {
  final _formKey = GlobalKey<FormState>();
  String title = '';
  String description = '';
  File? pickedImage;

  void _submit() async {
    if (!_formKey.currentState!.validate()) return;
    _formKey.currentState!.save();
    
    final firestoreService = context.read<FirestoreService>();
    final storageService = context.read<StorageService>();
    final user = context.read<UserModel?>();

    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('User not authenticated')),
      );
      return;
    }

    final r = ReliefRequest(
      id: '',
      title: title,
      description: description,
      requesterId: user.uid,
      createdAt: DateTime.now(),
    );
    
    final id = await firestoreService.createRequest(r);
    if (pickedImage != null) {
      final url = await storageService.uploadRequestImage(pickedImage!, id);
      await firestoreService.updateRequest(id, {'imageUrl': url});
    }
    
    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Request')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                decoration: const InputDecoration(labelText: 'Title'),
                validator: (value) =>
                    value?.isEmpty ?? true ? 'Please enter a title' : null,
                onSaved: (value) => title = value ?? '',
              ),
              const SizedBox(height: 16.0),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Description'),
                maxLines: 5,
                validator: (value) =>
                    value?.isEmpty ?? true ? 'Please enter a description' : null,
                onSaved: (value) => description = value ?? '',
              ),
              const SizedBox(height: 16.0),
              ElevatedButton(
                onPressed: _submit,
                child: const Text('Submit'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}