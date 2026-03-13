import json
from xmltodict import parse

def xml_to_json(xml_file_path, json_file_path):
    with open(xml_file_path, 'r', encoding='utf-8') as xml_file:
        xml_data = xml_file.read()
    json_data = parse(xml_data)
    with open(json_file_path, 'w', encoding='utf-8') as json_file:
        json.dump(json_data, json_file, indent=4, ensure_ascii=False)

if __name__ == "__main__":
    import sys
    if len(sys.argv) != 3:
        print("Usage: python main.py <xml_file> <json_file>")
        sys.exit(1)
    xml_file_path = sys.argv[1]
    json_file_path = sys.argv[2]
    xml_to_json(xml_file_path, json_file_path)
    print("XML to JSON conversion completed successfully!")