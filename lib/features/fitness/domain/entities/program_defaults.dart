import 'fitness_section.dart';
import 'health_program.dart';

/// The intro texts the shop launched with. The program form fills them in
/// while a program has none, so saving once publishes them; after that the
/// admin's own wording is kept.
abstract final class ProgramDefaults {
  static const String _hours = 'الإثنين والثلاثاء فقط، من 5:30 حتى 8:30 مساءً';
  static const String _slogan = 'جسدك أمانتنا… صحتك أولويتنا… هدفك مسؤوليتنا.';

  static const String _privacy =
      'معلوماتك وبياناتك في سرية تامة حتى بعد انتهاء رحلتك معنا، ولن يطّلع عليها سوى المسؤولة المختصة بقسم الصحة.';
  static const String _prepaid = 'البرنامج مسبق الدفع، ويتم التواصل معك بعد تأكيد عملية الدفع.';
  static const String _payment = 'الدفع عن طريق شام كاش عبر الكود المرفق بعد إرسال البيانات.';
  static const String _oneTime = 'البرنامج لمرة واحدة فقط، وفي حال أردتِ الاستمرار يُعدَّل البرنامج للحصول على نتائج أفضل.';

  static const String _weekly =
      'ويتم التواصل معك أسبوعياً في موعد يُحدَّد مسبقاً بينك وبين المسؤولة، للاطلاع على النتائج والتقدم الذي أحرزتِه ومناقشتها وإجراء التعديلات عند الحاجة.';

  static const String _workout =
      'يحتوي على كامل أيام التمرين وأيام الراحة ومدة كل تمرين، مع فيديوهات وصور وشرح دقيق لطريقة أداء الحركات دون التسبب بأي أذية للجسم، والتعليمات الواجب اتباعها خلال فترة البرنامج للوصول إلى هدفك (نزول الوزن / زيادة الوزن / لياقة / نحت / شد).';

  static HealthProgram fill(FitnessSection section, HealthProgram p) => switch (section) {
        FitnessSection.nutrition => _with(p,
            about: 'استشارية تغذية متخصصة في إعداد البرامج الغذائية بما يتناسب مع حالتك الصحية والجسدية.',
            howItWorks:
                'بعد تزويدنا بالمعلومات المطلوبة تتواصل معك الاستشارية المسؤولة عبر واتساب لاستكمال باقي البيانات، وإعداد برنامج غذائي شهري مخصص لكِ فقط، يحتوي على كامل الوجبات والأيام والتعليمات الواجب اتباعها خلال فترة البرنامج للوصول إلى هدفك، سواء نزول الوزن أو زيادته. $_weekly',
            notes: [
              'البرنامج يناسب حالتك الصحية فقط، والمشرفة غير مسؤولة عن بيعه أو تقديمه لشخص آخر غيرك.',
              _privacy,
              _prepaid,
              _payment,
            ],
            price: '5\$ شهرياً'),
        FitnessSection.yoga || FitnessSection.pilates => _with(p,
            about: 'اختصاصية رياضية في تمارين المقاومة والتمدد وبناء العضلات، وإعطاء الجسم مظهراً رشيقاً ومتناسقاً.',
            howItWorks:
                'بعد تزويدنا بالمعلومات المطلوبة تتواصل معك الاستشارية المسؤولة عبر واتساب لاستكمال باقي البيانات، وإعداد برنامج رياضي مخصص لكِ فقط. $_workout $_weekly',
            notes: [
              _oneTime,
              'البرنامج يناسب حالتك الصحية والجسدية فقط، والمشرفة غير مسؤولة عن بيعه أو تقديمه لشخص آخر غيرك.',
              _privacy,
              _prepaid,
              _payment,
            ],
            price: '5\$'),
        FitnessSection.bodyManagement => _with(p,
            about:
                'اختصاصية في علوم الرياضة والتغذية وإدارة الوزن، بخبرة عشر سنوات في هذا المجال، لمساعدتك في الحفاظ على وزن صحي وجسد رشيق.',
            howItWorks:
                'بعد تزويدنا بالمعلومات المطلوبة تتواصل معك الاستشارية المسؤولة عبر واتساب لاستكمال باقي البيانات، وإعداد برنامج متكامل غذائي ورياضي مخصص لكِ فقط، ومدعّم بتعليمات مثبتة طبياً تحسّن صحة جسدك ولياقته ومظهره. نضمن لكِ جسماً صحياً ورشيقاً مدى الحياة عند التزامك الجاد معنا. البرنامج الرياضي مُعدّ حسب حالتك الصحية والجسدية، و$_workout $_weekly',
            notes: [
              _oneTime,
              'البرنامج مُعدّ خصيصاً ليتناسب مع حالتك الصحية والجسدية، والمشرفة غير مسؤولة عن بيعه أو تقديمه لشخص آخر غيرك.',
              _privacy,
              _prepaid,
              _payment,
            ],
            price: '10\$'),
      };

  static HealthProgram _with(
    HealthProgram p, {
    required String about,
    required String howItWorks,
    required List<String> notes,
    required String price,
  }) =>
      p.copyWith(about: about, howItWorks: howItWorks, notes: notes, hours: _hours, price: price, slogan: _slogan);
}
