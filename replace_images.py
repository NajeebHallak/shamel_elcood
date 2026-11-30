import os
import re

# Asset mappings
assets = {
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
}

# General mapping logic for known URLs
# Instead of mapping specific URLs, since there are many, we can just replace ANY unsplash/coffeegeek URL with a random suitable asset, 
# but it's better to read the context (like the line before or same line) to see if it mentions specific categories.

def process_file(filepath):
    with open(filepath, 'r', encoding='utf-8') as f:
        content = f.read()

    original_content = content

    # Replace Image.network with Image.asset
    content = content.replace('Image.network(', 'Image.asset(')
    content = content.replace('NetworkImage(', 'AssetImage(')
    content = content.replace('CachedNetworkImage(', 'Image.asset(') # naive, but let's hope it's just Image.network

    # For lists of categories, we need to map URLs to assets based on keywords in the file
    lines = content.split('\n')
    for i, line in enumerate(lines):
        if 'http' in line and ('.jpg' in line or '.png' in line or '.webp' in line or 'unsplash' in line):
            # Extract the URL
            match = re.search(r"'(https?://[^']+)'", line)
            if match:
                url = match.group(1)
                
                # Determine context
                context = ""
                # Look 5 lines up and down for clues
                start = max(0, i-5)
                end = min(len(lines), i+5)
                context = " ".join(lines[start:end]).lower()

                replacement = assets['supermarket'] # default

                if 'قهوة' in context or 'اسبريسو' in context or 'لاتيه' in context or 'coffee' in context:
                    if i % 3 == 0:
                        replacement = assets['coffee_cup']
                    elif i % 3 == 1:
                        replacement = assets['cappuccino']
                    else:
                        replacement = assets['espresso_shot']
                elif 'سنيكرز' in context or 'شوكولاتة' in context or 'شيبس' in context or 'بطاطا' in context:
                    replacement = assets['snickers']
                elif 'عناية' in context or 'شخصية' in context:
                    replacement = assets['beauty']
                elif 'منظفات' in context:
                    replacement = assets['cleaning']
                elif 'ألبان' in context or 'حليب' in context or 'مشروبات' in context:
                    replacement = assets['dairy']
                elif 'غذائية' in context or 'معلبات' in context:
                    replacement = assets['canned']
                elif 'لحوم' in context:
                    replacement = assets['food']

                # Replace the URL in the line
                new_line = line.replace(url, replacement)
                lines[i] = new_line

    new_content = '\n'.join(lines)
    
    if new_content != original_content:
        with open(filepath, 'w', encoding='utf-8') as f:
            f.write(new_content)
        print(f"Updated {filepath}")

def main():
    for root, dirs, files in os.walk('lib'):
        for file in files:
            if file.endswith('.dart'):
                process_file(os.path.join(root, file))

if __name__ == '__main__':
    main()
