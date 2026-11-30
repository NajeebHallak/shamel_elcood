import 'dart:io';

void main() {
  final assets = {
    'snickers': 'assets/images/SNUK-about-story-4.jpg',
    'coffee_cup': 'assets/images/hq720.jpg',
    'cappuccino': 'assets/images/8624835-how-to-make-a-cappuccino-beauty-4x3-0301-13d55eaad60b42058f24369c292d4ccb.jpg',
    'espresso_shot': 'assets/images/Banner_crema-scaled_4791571d-b6c3-45b1-9a85-a1e17a9dc6a3.webp',
    'coffee_machine': 'assets/images/28bf2c31-a521-46c1-9b0a-62669c386cba-866.15384615385x1000-30VkwxELdw7n6hF1oTOWo3apWvicUckcyRAFFVeY.webp',
    'canned': 'assets/images/gg-canned-goods.jpg',
    'food': 'assets/images/Good_Food_Display_-_NCI_Visuals_Online.jpg',
    'supermarket': 'assets/images/Stop&Shop.jpg',
    'dairy': 'assets/images/images.jpg',
    'beauty': 'assets/images/images (1).jpg',
    'cleaning': 'assets/images/3c3f8239-e1e2-42bc-802e-fc1790663166.webp',
  };

  final dir = Directory('lib');
  final files = dir.listSync(recursive: true);

  for (var entity in files) {
    if (entity is File && entity.path.endsWith('.dart')) {
      final content = entity.readAsStringSync();
      var newContent = content.replaceAll('Image.network(', 'Image.asset(');
      newContent = newContent.replaceAll('NetworkImage(', 'AssetImage(');

      final lines = newContent.split('\n');
      final RegExp urlRegex = RegExp(r"'(https?://[^']+)'");

      for (int i = 0; i < lines.length; i++) {
        final line = lines[i];
        if (line.contains('http') &&
            (line.contains('.jpg') ||
                line.contains('.png') ||
                line.contains('.webp') ||
                line.contains('unsplash'))) {
          
          final match = urlRegex.firstMatch(line);
          if (match != null) {
            final url = match.group(1)!;

            // Determine context
            final start = (i - 5) < 0 ? 0 : (i - 5);
            final end = (i + 5) > lines.length ? lines.length : (i + 5);
            final context = lines.sublist(start, end).join(' ').toLowerCase();

            String replacement = assets['supermarket']!;

            if (context.contains('قهوة') || context.contains('اسبريسو') || context.contains('لاتيه') || context.contains('coffee')) {
              if (i % 3 == 0) {
                replacement = assets['coffee_cup']!;
              } else if (i % 3 == 1) {
                replacement = assets['cappuccino']!;
              } else {
                replacement = assets['espresso_shot']!;
              }
            } else if (context.contains('سنيكرز') || context.contains('شوكولاتة') || context.contains('شيبس') || context.contains('بطاطا')) {
              replacement = assets['snickers']!;
            } else if (context.contains('عناية') || context.contains('شخصية')) {
              replacement = assets['beauty']!;
            } else if (context.contains('منظفات') || context.contains('منظف')) {
              replacement = assets['cleaning']!;
            } else if (context.contains('ألبان') || context.contains('حليب') || context.contains('مشروبات') || context.contains('كولا')) {
              replacement = assets['dairy']!;
            } else if (context.contains('غذائية') || context.contains('معلبات')) {
              replacement = assets['canned']!;
            } else if (context.contains('لحوم')) {
              replacement = assets['food']!;
            }

            lines[i] = line.replaceFirst(url, replacement);
          }
        }
      }

      final updatedContent = lines.join('\n');
      if (updatedContent != content) {
        entity.writeAsStringSync(updatedContent);
        print('Updated ${entity.path}');
      }
    }
  }
}
