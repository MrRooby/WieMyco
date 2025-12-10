import re
import os

file_path = 'wiemyco/lib/models/mushroom_data.dart'

if not os.path.exists(file_path):
    print(f"File not found: {file_path}")
    if os.path.exists('lib/models/mushroom_data.dart'):
        file_path = 'lib/models/mushroom_data.dart'
    else:
        print("Cannot find file.")
        exit(1)

print(f"Reading {file_path}...")

with open(file_path, 'r') as f:
    content = f.read()

lines = content.split('\n')
new_lines = []
current_id = None
current_name = None
replaced_count = 0

for i, line in enumerate(lines):
    id_match = re.search(r"id:\s*'(\d+)'", line)
    if id_match:
        current_id = int(id_match.group(1))
    
    name_match = re.search(r"name:\s*'([^']+)'", line)
    if name_match:
        current_name = name_match.group(1)
        
    if "imageUrl:" in line:
        if current_id is not None and current_id > 3:
            if current_id == 4:
                new_url = "https://upload.wikimedia.org/wikipedia/commons/thumb/9/95/Imleria_badia_LC00337.jpg/640px-Imleria_badia_LC00337.jpg"
            else:
                encoded_name = current_name.replace(' ', '+') if current_name else f"Mushroom+{current_id}"
                new_url = f"https://placehold.co/600x400/png?text={encoded_name}"
            
            indent = line.split("imageUrl:")[0]
            new_lines.append(f"{indent}imageUrl: '{new_url}',")
            replaced_count += 1
        else:
            new_lines.append(line)
    else:
        new_lines.append(line)

with open(file_path, 'w') as f:
    f.write('\n'.join(new_lines))

print(f"Fixed URLs. Replaced {replaced_count} lines.")
