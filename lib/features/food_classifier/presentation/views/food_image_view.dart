import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:choppacity_ai_tools/core/widgets/custom_app_bar.dart';
import 'package:choppacity_ai_tools/features/food_classifier/presentation/viewmodels/food_view_model.dart';

class FoodImageView extends ConsumerStatefulWidget {
  const FoodImageView({super.key});

  @override
  ConsumerState<FoodImageView> createState() => _FoodImageViewState();
}

class _FoodImageViewState extends ConsumerState<FoodImageView> {
  File? _selectedImage;
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        _selectedImage = File(image.path);
      });
    }
  }

  void _analyzeFood() {
    if (_selectedImage != null) {
      ref.read(foodPredictionProvider.notifier).predictFood(_selectedImage!);
    }
  }

  void _showAllFoodsBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.75,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Consumer(
            builder: (context, ref, child) {
              final classesAsync = ref.watch(foodClassesProvider);
              return Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Supported Foods',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 16),
                    const Text('Our AI model is trained to recognize specific dishes. Uploading items outside this list may produce inaccurate results.'),
                    const SizedBox(height: 24),
                    Expanded(
                      child: classesAsync.when(
                        data: (classes) => ListView.builder(
                          itemCount: classes.length,
                          itemBuilder: (context, index) {
                            return ListTile(
                              title: Text(classes[index]),
                            );
                          },
                        ),
                        loading: () => const Center(child: CircularProgressIndicator()),
                        error: (err, stack) => const Center(child: Text('Failed to load supported foods.', style: TextStyle(color: Colors.red))),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final predictionState = ref.watch(foodPredictionProvider);

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: const CustomAppBar(title: 'Food Identifier'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Supported Dishes', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 12),
            SizedBox(
              height: 40,
              child: Consumer(
                builder: (context, ref, child) {
                  final classesAsync = ref.watch(foodClassesProvider);
                  return classesAsync.when(
                    data: (classes) {
                      final previewClasses = classes.take(4).toList();
                      return ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          ...previewClasses.map((food) => Padding(
                                padding: const EdgeInsets.only(right: 8.0),
                                child: Chip(
                                  label: Text(food, style: const TextStyle(fontWeight: FontWeight.w600)),
                                  backgroundColor: Colors.white,
                                  side: BorderSide(color: Colors.grey[300]!),
                                ),
                              )),
                          ActionChip(
                            label: Text('+${classes.length > 4 ? classes.length - 4 : 0} more', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                            backgroundColor: const Color(0xFF4F46E5),
                            onPressed: _showAllFoodsBottomSheet,
                          ),
                        ],
                      );
                    },
                    loading: () => const Center(child: CircularProgressIndicator()),
                    error: (err, stack) => const Text('Error loading classes'),
                  );
                },
              ),
            ),
            const SizedBox(height: 32),

            GestureDetector(
              onTap: _pickImage,
              child: Container(
                height: 300,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: _selectedImage == null ? Colors.grey[300]! : Colors.transparent,
                    width: 2,
                    style: _selectedImage == null ? BorderStyle.solid : BorderStyle.none,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                clipBehavior: Clip.antiAlias,
                child: _selectedImage == null
                    ? Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.add_a_photo_rounded, size: 64, color: Colors.grey[400]),
                          const SizedBox(height: 16),
                          Text(
                            'Tap to upload food photo',
                            style: TextStyle(fontSize: 16, color: Colors.grey[600], fontWeight: FontWeight.w500),
                          ),
                        ],
                      )
                    : Stack(
                        fit: StackFit.expand,
                        children: [
                          Image.file(_selectedImage!, fit: BoxFit.cover),
                          Positioned(
                            top: 16,
                            right: 16,
                            child: CircleAvatar(
                              backgroundColor: Colors.black54,
                              child: IconButton(
                                icon: const Icon(Icons.close, color: Colors.white),
                                onPressed: () => setState(() => _selectedImage = null),
                              ),
                            ),
                          ),
                        ],
                      ),
              ),
            ),
            const SizedBox(height: 32),

            ElevatedButton(
              onPressed: _selectedImage == null || predictionState.isLoading ? null : _analyzeFood,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF4F46E5),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 4,
              ),
              child: predictionState.isLoading
                  ? const SizedBox(
                      height: 24,
                      width: 24,
                      child: CircularProgressIndicator(color: Colors.white, strokeWidth: 3),
                    )
                  : const Text('Analyze Food 🔍', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 32),

            predictionState.when(
              data: (prediction) {
                if (prediction == null) return const SizedBox.shrink();
                
                final topPrediction = prediction.predictions.isNotEmpty ? prediction.predictions.first : null;
                
                return Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 20, offset: const Offset(0, 10)),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (topPrediction != null) ...[
                        Text(
                          '🎯 ${topPrediction.confidence.toStringAsFixed(1)}% Match',
                          style: const TextStyle(color: Color(0xFF4F46E5), fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          topPrediction.food.toUpperCase(),
                          style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900, letterSpacing: 1.2),
                        ),
                        const SizedBox(height: 24),
                        const Text('CONFIDENCE DISTRIBUTION', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey)),
                        const SizedBox(height: 16),
                        
                        ...prediction.predictions.map((p) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(p.food, style: const TextStyle(fontWeight: FontWeight.w600)),
                                    Text('${p.confidence.toStringAsFixed(1)}%', style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.grey)),
                                  ],
                                ),
                                const SizedBox(height: 6),
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(4),
                                  child: LinearProgressIndicator(
                                    value: p.confidence / 100,
                                    minHeight: 8,
                                    backgroundColor: Colors.grey[200],
                                    color: p == topPrediction ? const Color(0xFF4F46E5) : Colors.grey[400],
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                      ]
                    ],
                  ),
                );
              },
              error: (error, stackTrace) => Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: Colors.red[50], borderRadius: BorderRadius.circular(12)),
                child: Row(
                  children: [
                    const Icon(Icons.error_outline, color: Colors.red),
                    const SizedBox(width: 12),
                    Expanded(child: Text(error.toString(), style: const TextStyle(color: Colors.red))),
                  ],
                ),
              ),
              loading: () => const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }
}
