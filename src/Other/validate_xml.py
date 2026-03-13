# Validate XML file
import xml.etree.ElementTree as ET
import sys

if __name__ == "__main__":
    if len(sys.argv) != 2:
        print("Usage: python validate_xml.py <xml_file>")
        sys.exit(1)
    xml_file = sys.argv[1]
    try:
        tree = ET.parse(xml_file)
        print(f"{xml_file} is well-formed XML.")
    except ET.ParseError as e:
        print(f"{xml_file} is not well-formed XML:")
        print(e)
