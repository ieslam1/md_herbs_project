import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';
import '../../widgets/loading_widget.dart';

class DoctorsScreen extends StatefulWidget {
  const DoctorsScreen({super.key});

  @override
  State<DoctorsScreen> createState() => _DoctorsScreenState();
}

class _DoctorsScreenState extends State<DoctorsScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedSpecialty = 'All';
  String _sortBy = 'rating';
  bool _onlineOnly = false;
  bool _isLoading = false;

  final List<String> _specialties = [
    'All',
    'Herbal Medicine',
    'Traditional Medicine',
    'Holistic Health',
    'Ayurveda',
    'Chinese Medicine',
    'Nutrition',
  ];

  final List<Map<String, dynamic>> _doctors = [
    {
      'id': '1',
      'name': 'Dr. Sarah Johnson',
      'specialty': 'Herbal Medicine',
      'experience': 8,
      'rating': 4.8,
      'reviewCount': 124,
      'fee': 50.0,
      'isOnline': true,
      'bio': 'Specialized in traditional herbal medicine with 8 years of experience helping patients achieve natural wellness.',
      'credentials': 'MD, Herbalist Certification',
      'nextAvailable': '2:00 PM Today',
      'languages': ['English', 'Arabic'],
    },
    {
      'id': '2',
      'name': 'Dr. Michael Chen',
      'specialty': 'Traditional Medicine',
      'experience': 12,
      'rating': 4.6,
      'reviewCount': 98,
      'fee': 60.0,
      'isOnline': false,
      'bio': 'Expert in Chinese Traditional Medicine and acupuncture with over a decade of practice.',
      'credentials': 'MD, TCM Practitioner',
      'nextAvailable': 'Tomorrow 10:00 AM',
      'languages': ['English', 'Chinese'],
    },
    {
      'id': '3',
      'name': 'Dr. Emma Wilson',
      'specialty': 'Holistic Health',
      'experience': 6,
      'rating': 4.7,
      'reviewCount': 87,
      'fee': 45.0,
      'isOnline': true,
      'bio': 'Integrative medicine practitioner focusing on whole-body wellness and preventive care.',
      'credentials': 'MD, Integrative Medicine Certification',
      'nextAvailable': '4:00 PM Today',
      'languages': ['English'],
    },
    {
      'id': '4',
      'name': 'Dr. Ahmed Hassan',
      'specialty': 'Ayurveda',
      'experience': 15,
      'rating': 4.9,
      'reviewCount': 156,
      'fee': 70.0,
      'isOnline': true,
      'bio': 'Ayurvedic medicine expert with extensive experience in pulse diagnosis and herbal treatments.',
      'credentials': 'BAMS, MD Ayurveda',
      'nextAvailable': 'Tomorrow 9:00 AM',
      'languages': ['English', 'Hindi', 'Arabic'],
    },
  ];

  List<Map<String, dynamic>> get _filteredDoctors {
    var filtered = _doctors.where((doctor) {
      final matchesSearch = _searchController.text.isEmpty ||
          doctor['name'].toLowerCase().contains(_searchController.text.toLowerCase()) ||
          doctor['specialty'].toLowerCase().contains(_searchController.text.toLowerCase());

      final matchesSpecialty = _selectedSpecialty == 'All' ||
          doctor['specialty'] == _selectedSpecialty;

      final matchesOnline = !_onlineOnly || doctor['isOnline'];

      return matchesSearch && matchesSpecialty && matchesOnline;
    }).toList();

    // Sort the filtered list
    switch (_sortBy) {
      case 'rating':
        filtered.sort((a, b) => b['rating'].compareTo(a['rating']));
        break;
      case 'experience':
        filtered.sort((a, b) => b['experience'].compareTo(a['experience']));
        break;
      case 'fee':
        filtered.sort((a, b) => a['fee'].compareTo(b['fee']));
        break;
    }

    return filtered;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Search and Filter Section
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: Column(
              children: [
                // Search Bar
                TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Search doctors...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              _searchController.clear();
                              setState(() {});
                            },
                          )
                        : null,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: AppColors.inputBorder),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: AppColors.inputBorder),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: AppColors.primary, width: 2),
                    ),
                  ),
                  onChanged: (value) => setState(() {}),
                ),

                const SizedBox(height: 12),

                // Filters Row
                Row(
                  children: [
                    // Specialty Filter
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        value: _selectedSpecialty,
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide(color: AppColors.inputBorder),
                          ),
                        ),
                        items: _specialties.map((specialty) {
                          return DropdownMenuItem(
                            value: specialty,
                            child: Text(specialty, style: const TextStyle(fontSize: 14)),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            _selectedSpecialty = value!;
                          });
                        },
                      ),
                    ),

                    const SizedBox(width: 8),

                    // Sort Filter
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        value: _sortBy,
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide(color: AppColors.inputBorder),
                          ),
                        ),
                        items: const [
                          DropdownMenuItem(value: 'rating', child: Text('Rating', style: TextStyle(fontSize: 14))),
                          DropdownMenuItem(value: 'experience', child: Text('Experience', style: TextStyle(fontSize: 14))),
                          DropdownMenuItem(value: 'fee', child: Text('Fee', style: TextStyle(fontSize: 14))),
                        ],
                        onChanged: (value) {
                          setState(() {
                            _sortBy = value!;
                          });
                        },
                      ),
                    ),

                    const SizedBox(width: 8),

                    // Filter Button
                    IconButton(
                      onPressed: _showFilterBottomSheet,
                      icon: Icon(
                        Icons.tune,
                        color: AppColors.primary,
                      ),
                      style: IconButton.styleFrom(
                        backgroundColor: AppColors.primary.withOpacity(0.1),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Results
          Expanded(
            child: _isLoading
                ? const Center(child: LoadingWidget(message: 'Loading doctors...'))
                : _filteredDoctors.isEmpty
                    ? _buildEmptyState()
                    : _buildDoctorsList(),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.medical_services_outlined,
            size: 64,
            color: AppColors.textSecondary.withOpacity(0.5),
          ),
          const SizedBox(height: 16),
          Text(
            'No doctors found',
            style: AppTextStyles.h5.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Try adjusting your search or filter criteria',
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDoctorsList() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _filteredDoctors.length,
      itemBuilder: (context, index) {
        final doctor = _filteredDoctors[index];
        return _buildDoctorCard(doctor);
      },
    );
  }

  Widget _buildDoctorCard(Map<String, dynamic> doctor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: InkWell(
        onTap: () => _showDoctorDetails(doctor),
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Doctor Avatar
                  Stack(
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundColor: AppColors.primary.withOpacity(0.1),
                        child: Icon(
                          Icons.person,
                          color: AppColors.primary,
                          size: 30,
                        ),
                      ),
                      if (doctor['isOnline'])
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: Container(
                            width: 16,
                            height: 16,
                            decoration: BoxDecoration(
                              color: AppColors.success,
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 2),
                            ),
                          ),
                        ),
                    ],
                  ),

                  const SizedBox(width: 16),

                  // Doctor Info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                doctor['name'],
                                style: AppTextStyles.h5.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: doctor['isOnline']
                                    ? AppColors.success.withOpacity(0.1)
                                    : AppColors.textSecondary.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                doctor['isOnline'] ? 'Online' : 'In-Person',
                                style: AppTextStyles.caption.copyWith(
                                  color: doctor['isOnline']
                                      ? AppColors.success
                                      : AppColors.textSecondary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 4),

                        Text(
                          doctor['specialty'],
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Row(
                          children: [
                            Icon(Icons.star, color: Colors.amber, size: 16),
                            const SizedBox(width: 4),
                            Text(
                              '${doctor['rating']} (${doctor['reviewCount']} reviews)',
                              style: AppTextStyles.caption,
                            ),
                            const SizedBox(width: 16),
                            Icon(Icons.work_outline, color: AppColors.textSecondary, size: 16),
                            const SizedBox(width: 4),
                            Text(
                              '${doctor['experience']} years',
                              style: AppTextStyles.caption,
                            ),
                          ],
                        ),

                        const SizedBox(height: 8),

                        Text(
                          'Next available: ${doctor['nextAvailable']}',
                          style: AppTextStyles.caption.copyWith(
                            color: AppColors.success,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Action Buttons
              Row(
                children: [
                  Text(
                    '\$${doctor['fee'].toStringAsFixed(0)} JOD',
                    style: AppTextStyles.h5.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  OutlinedButton(
                    onPressed: () => _showDoctorDetails(doctor),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.primary,
                      side: BorderSide(color: AppColors.primary),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      minimumSize: const Size(80, 36),
                    ),
                    child: const Text('View Profile'),
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton(
                    onPressed: () => _bookAppointment(doctor),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      minimumSize: const Size(100, 36),
                    ),
                    child: const Text('Book Now'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showFilterBottomSheet() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Filters',
              style: AppTextStyles.h4.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            CheckboxListTile(
              title: const Text('Online consultations only'),
              value: _onlineOnly,
              onChanged: (value) {
                setState(() {
                  _onlineOnly = value!;
                });
                Navigator.pop(context);
              },
              activeColor: AppColors.primary,
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  setState(() {
                    _selectedSpecialty = 'All';
                    _sortBy = 'rating';
                    _onlineOnly = false;
                    _searchController.clear();
                  });
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Clear Filters'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showDoctorDetails(Map<String, dynamic> doctor) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.8,
        maxChildSize: 0.95,
        minChildSize: 0.5,
        builder: (context, scrollController) => Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            children: [
              // Handle
              Container(
                margin: const EdgeInsets.only(top: 8),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.inputBorder,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),

              Expanded(
                child: SingleChildScrollView(
                  controller: scrollController,
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Doctor Header
                      Row(
                        children: [
                          Stack(
                            children: [
                              CircleAvatar(
                                radius: 40,
                                backgroundColor: AppColors.primary.withOpacity(0.1),
                                child: Icon(
                                  Icons.person,
                                  color: AppColors.primary,
                                  size: 40,
                                ),
                              ),
                              if (doctor['isOnline'])
                                Positioned(
                                  bottom: 0,
                                  right: 0,
                                  child: Container(
                                    width: 20,
                                    height: 20,
                                    decoration: BoxDecoration(
                                      color: AppColors.success,
                                      shape: BoxShape.circle,
                                      border: Border.all(color: Colors.white, width: 3),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  doctor['name'],
                                  style: AppTextStyles.h3.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  doctor['specialty'],
                                  style: AppTextStyles.bodyLarge.copyWith(
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    Icon(Icons.star, color: Colors.amber, size: 18),
                                    const SizedBox(width: 4),
                                    Text(
                                      '${doctor['rating']} (${doctor['reviewCount']} reviews)',
                                      style: AppTextStyles.bodyMedium.copyWith(
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),

                      // About Section
                      Text(
                        'About',
                        style: AppTextStyles.h5.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        doctor['bio'],
                        style: AppTextStyles.bodyMedium,
                      ),

                      const SizedBox(height: 20),

                      // Details Grid
                      Row(
                        children: [
                          Expanded(
                            child: _buildDetailCard(
                              Icons.work_outline,
                              'Experience',
                              '${doctor['experience']} years',
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _buildDetailCard(
                              Icons.monetization_on_outlined,
                              'Consultation Fee',
                              '\$${doctor['fee'].toStringAsFixed(0)} JOD',
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),

                      Row(
                        children: [
                          Expanded(
                            child: _buildDetailCard(
                              Icons.schedule,
                              'Next Available',
                              doctor['nextAvailable'],
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _buildDetailCard(
                              Icons.school_outlined,
                              'Credentials',
                              doctor['credentials'],
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      // Languages
                      Text(
                        'Languages',
                        style: AppTextStyles.h5.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        children: (doctor['languages'] as List<String>)
                            .map((lang) => Chip(
                                  label: Text(lang),
                                  backgroundColor: AppColors.primary.withOpacity(0.1),
                                  labelStyle: TextStyle(color: AppColors.primary),
                                ))
                            .toList(),
                      ),

                      const SizedBox(height: 32),

                      // Action Buttons
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () {
                                // TODO: Add to favorites
                              },
                              icon: const Icon(Icons.favorite_border),
                              label: const Text('Save'),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: AppColors.primary,
                                side: BorderSide(color: AppColors.primary),
                                padding: const EdgeInsets.symmetric(vertical: 12),
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () {
                                Navigator.pop(context);
                                _bookAppointment(doctor);
                              },
                              icon: const Icon(Icons.calendar_today),
                              label: const Text('Book Now'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primary,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(vertical: 12),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailCard(IconData icon, String label, String value) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.backgroundGrey,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(icon, color: AppColors.primary, size: 24),
          const SizedBox(height: 8),
          Text(
            label,
            style: AppTextStyles.caption.copyWith(
              color: AppColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: AppTextStyles.labelMedium.copyWith(
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  void _bookAppointment(Map<String, dynamic> doctor) {
    final authProvider = context.read<AuthProvider>();

    if (!authProvider.isLoggedIn) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please log in to book an appointment')),
      );
      return;
    }

    // Show appointment booking dialog
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Book Appointment'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Doctor: ${doctor['name']}'),
            const SizedBox(height: 8),
            Text('Specialty: ${doctor['specialty']}'),
            const SizedBox(height: 8),
            Text('Fee: \$${doctor['fee'].toStringAsFixed(0)} JOD'),
            const SizedBox(height: 16),
            Text(
              'Appointment booking functionality will be implemented with the backend integration.',
              style: AppTextStyles.bodySmall.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Appointment request sent to ${doctor['name']}'),
                  backgroundColor: AppColors.success,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
            ),
            child: const Text('Book'),
          ),
        ],
      ),
    );
  }
}