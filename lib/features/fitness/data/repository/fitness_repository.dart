import '../../domain/entities/fitness_submission.dart';
import '../../domain/entities/health_program.dart';

abstract class FitnessRepository {
  Future<List<HealthProgram>> getPrograms();
  /// Creates or replaces the program under its (fixed) id.
  Future<void> saveProgram(HealthProgram program, {required int order});
  Future<void> deleteProgram(String id);

  /// Newest first, the latest [FirebaseAdminFitnessRepository.pageSize].
  Future<List<FitnessSubmission>> getSubmissions();

  /// Moves a request along; contacted/closed tell the customer.
  Future<void> updateStatus(FitnessSubmission submission, SubmissionStatus status);

  /// A written reply from the specialist, delivered to the customer's messages.
  Future<void> reply(FitnessSubmission submission, String text);

  /// Confirms or rejects the program's payment; the customer gets a message.
  Future<void> setPayment(FitnessSubmission submission, ProgramPayment payment, {String? reason});

  /// The number customers reach from the supplements page and from
  /// consult-only products (config/fitness).
  Future<String> getSpecialistWhatsapp();
  Future<void> setSpecialistWhatsapp(String number);
}
