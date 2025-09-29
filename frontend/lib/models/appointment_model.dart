class AppointmentModel {
  final String id;
  final String patientId;
  final String doctorId;
  final String doctorName;
  final String? doctorImage;
  final String type;
  final DateTime date;
  final TimeSlot timeSlot;
  final int duration;
  final String status;
  final String reason;
  final List<String> symptoms;
  final String? patientNotes;
  final String? doctorNotes;
  final AppointmentFee fee;
  final DateTime createdAt;

  AppointmentModel({
    required this.id,
    required this.patientId,
    required this.doctorId,
    required this.doctorName,
    this.doctorImage,
    required this.type,
    required this.date,
    required this.timeSlot,
    required this.duration,
    required this.status,
    required this.reason,
    required this.symptoms,
    this.patientNotes,
    this.doctorNotes,
    required this.fee,
    required this.createdAt,
  });

  factory AppointmentModel.fromJson(Map<String, dynamic> json) {
    return AppointmentModel(
      id: json['_id'] ?? json['id'] ?? '',
      patientId: json['patient'] ?? '',
      doctorId: json['doctor'] ?? '',
      doctorName: json['doctorName'] ?? 'Dr. Unknown',
      doctorImage: json['doctorImage'],
      type: json['type'] ?? 'online',
      date: DateTime.parse(json['date']),
      timeSlot: TimeSlot.fromJson(json['timeSlot'] ?? {}),
      duration: json['duration'] ?? 60,
      status: json['status'] ?? 'pending',
      reason: json['reason'] ?? '',
      symptoms: List<String>.from(json['symptoms'] ?? []),
      patientNotes: json['patientNotes'],
      doctorNotes: json['doctorNotes'],
      fee: AppointmentFee.fromJson(json['fee'] ?? {}),
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
    );
  }

  bool get isUpcoming => date.isAfter(DateTime.now()) && (status == 'pending' || status == 'confirmed');
  bool get isPast => date.isBefore(DateTime.now()) || status == 'completed';
  bool get canBeCancelled => isUpcoming && status != 'cancelled';
  bool get isOnline => type == 'online';
  bool get isOffline => type == 'offline';

  String get statusText {
    switch (status) {
      case 'pending':
        return 'Pending';
      case 'confirmed':
        return 'Confirmed';
      case 'cancelled':
        return 'Cancelled';
      case 'completed':
        return 'Completed';
      case 'no_show':
        return 'No Show';
      default:
        return 'Unknown';
    }
  }

  String get typeText {
    return isOnline ? 'Online Consultation' : 'In-Person Visit';
  }

  String get dateTimeText {
    final dateStr = '${date.day}/${date.month}/${date.year}';
    return '$dateStr at ${timeSlot.start} - ${timeSlot.end}';
  }
}

class TimeSlot {
  final String start;
  final String end;

  TimeSlot({
    required this.start,
    required this.end,
  });

  factory TimeSlot.fromJson(Map<String, dynamic> json) {
    return TimeSlot(
      start: json['start'] ?? '',
      end: json['end'] ?? '',
    );
  }
}

class AppointmentFee {
  final double amount;
  final String currency;
  final String paymentStatus;

  AppointmentFee({
    required this.amount,
    required this.currency,
    required this.paymentStatus,
  });

  factory AppointmentFee.fromJson(Map<String, dynamic> json) {
    return AppointmentFee(
      amount: (json['amount'] ?? 0.0).toDouble(),
      currency: json['currency'] ?? 'JOD',
      paymentStatus: json['paymentStatus'] ?? 'pending',
    );
  }

  String get amountText => '$amount $currency';
}