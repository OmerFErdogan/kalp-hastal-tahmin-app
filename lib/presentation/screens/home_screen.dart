import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/health_check_provider.dart';
import '../providers/patient_form_provider.dart';
import '../providers/prediction_provider.dart';
import '../widgets/form_dropdown.dart';
import '../widgets/form_slider.dart';
import '../widgets/section_card.dart';
import 'result_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HealthCheckProvider>().checkHealth();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kalp Hastaligi Tahmini'),
        actions: [
          Consumer<HealthCheckProvider>(
            builder: (context, provider, _) {
              return IconButton(
                onPressed: () => provider.checkHealth(),
                icon: Icon(
                  Icons.cloud,
                  color: switch (provider.state) {
                    HealthCheckState.loaded when provider.isApiHealthy =>
                      Colors.green,
                    HealthCheckState.loading => Colors.orange,
                    _ => Colors.red,
                  },
                ),
                tooltip: switch (provider.state) {
                  HealthCheckState.loaded when provider.isApiHealthy =>
                    'API Baglantisi Aktif',
                  HealthCheckState.loading => 'Kontrol Ediliyor...',
                  _ => 'API Baglantisi Yok',
                },
              );
            },
          ),
        ],
      ),
      body: Consumer<PatientFormProvider>(
        builder: (context, formProvider, _) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildApiStatus(),
                const SizedBox(height: 16),
                _buildPersonalInfoSection(formProvider),
                _buildVitalSignsSection(formProvider),
                _buildCardiacSection(formProvider),
                _buildExerciseSection(formProvider),
                _buildOptionalSection(formProvider),
                const SizedBox(height: 24),
                _buildSubmitButton(),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildApiStatus() {
    return Consumer<HealthCheckProvider>(
      builder: (context, provider, _) {
        if (provider.state == HealthCheckState.error) {
          return Card(
            color: Colors.red.shade50,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  const Icon(Icons.error_outline, color: Colors.red),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'API baglantisi kurulamadi. Lutfen sunucuyu kontrol edin.',
                      style: TextStyle(color: Colors.red.shade700),
                    ),
                  ),
                  TextButton(
                    onPressed: () => provider.checkHealth(),
                    child: const Text('Tekrar Dene'),
                  ),
                ],
              ),
            ),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildPersonalInfoSection(PatientFormProvider provider) {
    return SectionCard(
      title: 'Kisisel Bilgiler',
      children: [
        FormSlider(
          label: 'Yas',
          value: provider.age.toDouble(),
          min: 20,
          max: 100,
          divisions: 80,
          valueLabel: (v) => '${v.toInt()} yas',
          onChanged: (v) => provider.setAge(v.toInt()),
        ),
        FormDropdown(
          label: 'Cinsiyet',
          value: provider.sex,
          items: const [
            DropdownMenuItem(value: 0, child: Text('Kadin')),
            DropdownMenuItem(value: 1, child: Text('Erkek')),
          ],
          onChanged: (v) => provider.setSex(v ?? 1),
        ),
      ],
    );
  }

  Widget _buildVitalSignsSection(PatientFormProvider provider) {
    return SectionCard(
      title: 'Vital Bulgular',
      children: [
        FormSlider(
          label: 'Dinlenme Kan Basinci (mmHg)',
          value: provider.restingBp.toDouble(),
          min: 80,
          max: 200,
          divisions: 120,
          valueLabel: (v) => '${v.toInt()} mmHg',
          onChanged: (v) => provider.setRestingBp(v.toInt()),
        ),
        FormSlider(
          label: 'Kolesterol (mg/dl)',
          value: provider.cholesterol.toDouble(),
          min: 100,
          max: 400,
          divisions: 300,
          valueLabel: (v) => '${v.toInt()} mg/dl',
          onChanged: (v) => provider.setCholesterol(v.toInt()),
        ),
        FormDropdown(
          label: 'Aclik Kan Sekeri > 120 mg/dl',
          value: provider.fastingBloodSugar,
          items: const [
            DropdownMenuItem(value: 0, child: Text('Hayir')),
            DropdownMenuItem(value: 1, child: Text('Evet')),
          ],
          onChanged: (v) => provider.setFastingBloodSugar(v ?? 0),
        ),
      ],
    );
  }

  Widget _buildCardiacSection(PatientFormProvider provider) {
    return SectionCard(
      title: 'Kardiyak Bulgular',
      children: [
        FormDropdown(
          label: 'Gogus Agrisi Tipi',
          value: provider.chestPainType,
          items: const [
            DropdownMenuItem(value: 0, child: Text('Tipik Anjin')),
            DropdownMenuItem(value: 1, child: Text('Atipik Anjin')),
            DropdownMenuItem(value: 2, child: Text('Anjin Disi Agri')),
            DropdownMenuItem(value: 3, child: Text('Asemptomatik')),
          ],
          onChanged: (v) => provider.setChestPainType(v ?? 0),
        ),
        FormDropdown(
          label: 'Dinlenme EKG Sonucu',
          value: provider.restingEcg,
          items: const [
            DropdownMenuItem(value: 0, child: Text('Normal')),
            DropdownMenuItem(value: 1, child: Text('ST-T Dalga Anormalligi')),
            DropdownMenuItem(value: 2, child: Text('Sol Ventrikul Hipertrofisi')),
          ],
          onChanged: (v) => provider.setRestingEcg(v ?? 0),
        ),
        FormSlider(
          label: 'ST Depresyon (Oldpeak)',
          value: provider.oldpeak,
          min: 0,
          max: 6,
          divisions: 60,
          onChanged: (v) => provider.setOldpeak(v),
        ),
        FormDropdown(
          label: 'ST Segment Egimi',
          value: provider.stSlope,
          items: const [
            DropdownMenuItem(value: 0, child: Text('Yukari Egimli')),
            DropdownMenuItem(value: 1, child: Text('Duz')),
            DropdownMenuItem(value: 2, child: Text('Asagi Egimli')),
          ],
          onChanged: (v) => provider.setStSlope(v ?? 0),
        ),
      ],
    );
  }

  Widget _buildExerciseSection(PatientFormProvider provider) {
    return SectionCard(
      title: 'Egzersiz Verileri',
      children: [
        FormSlider(
          label: 'Maksimum Kalp Atisi',
          value: provider.maxHeartRate.toDouble(),
          min: 60,
          max: 220,
          divisions: 160,
          valueLabel: (v) => '${v.toInt()} bpm',
          onChanged: (v) => provider.setMaxHeartRate(v.toInt()),
        ),
        FormDropdown(
          label: 'Egzersizde Gogus Agrisi',
          value: provider.exerciseAngina,
          items: const [
            DropdownMenuItem(value: 0, child: Text('Hayir')),
            DropdownMenuItem(value: 1, child: Text('Evet')),
          ],
          onChanged: (v) => provider.setExerciseAngina(v ?? 0),
        ),
      ],
    );
  }

  Widget _buildOptionalSection(PatientFormProvider provider) {
    return SectionCard(
      title: 'Opsiyonel Veriler',
      children: [
        FormDropdown(
          label: 'Floro ile Gorulen Damar Sayisi',
          value: provider.ca,
          items: const [
            DropdownMenuItem(value: 0, child: Text('0')),
            DropdownMenuItem(value: 1, child: Text('1')),
            DropdownMenuItem(value: 2, child: Text('2')),
            DropdownMenuItem(value: 3, child: Text('3')),
            DropdownMenuItem(value: 4, child: Text('4')),
          ],
          onChanged: (v) => provider.setCa(v ?? 0),
        ),
        FormDropdown(
          label: 'Thalassemia',
          value: provider.thal,
          items: const [
            DropdownMenuItem(value: 0, child: Text('Normal')),
            DropdownMenuItem(value: 1, child: Text('Sabit Kusur')),
            DropdownMenuItem(value: 2, child: Text('Geri Donusumlu Kusur')),
            DropdownMenuItem(value: 3, child: Text('Thalassemia')),
          ],
          onChanged: (v) => provider.setThal(v ?? 0),
        ),
      ],
    );
  }

  Widget _buildSubmitButton() {
    return Consumer2<PredictionProvider, PatientFormProvider>(
      builder: (context, predictionProvider, formProvider, _) {
        final isLoading = predictionProvider.state == PredictionState.loading;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FilledButton.icon(
              onPressed: isLoading ? null : () => _onSubmit(context),
              icon: isLoading
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Icon(Icons.favorite),
              label: Text(isLoading ? 'Analiz Ediliyor...' : 'Tahmin Yap'),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: isLoading ? null : () => formProvider.reset(),
              icon: const Icon(Icons.refresh),
              label: const Text('Formu Sifirla'),
            ),
          ],
        );
      },
    );
  }

  Future<void> _onSubmit(BuildContext context) async {
    final formProvider = context.read<PatientFormProvider>();
    final predictionProvider = context.read<PredictionProvider>();

    await predictionProvider.predict(formProvider.toPatientData());

    if (!mounted) return;

    if (predictionProvider.state == PredictionState.loaded) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ResultScreen(result: predictionProvider.result!),
        ),
      );
    } else if (predictionProvider.state == PredictionState.error) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(predictionProvider.errorMessage ?? 'Bir hata olustu'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
}
