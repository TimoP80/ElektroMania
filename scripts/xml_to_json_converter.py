#!/usr/bin/env python3
"""
ElektroMania XML to JSON Converter

This script converts XML files to JSON format with proper handling of
ElektroMania's data structures.

Usage:
    python xml_to_json_converter.py <input.xml> <output.json>
    python xml_to_json_converter.py --batch <directory>
"""

import sys
import os
import json
import argparse
from pathlib import Path
from typing import Dict, Any, List, Union
import xml.etree.ElementTree as ET


def xml_to_dict(element: ET.Element) -> Union[Dict[str, Any], str, List]:
    """
    Convert an XML element to a Python dictionary.
    
    Handles:
    - Simple text nodes
    - Attributes (prefixed with @)
    - Nested elements
    - Repeated elements (converted to arrays)
    """
    result = {}
    
    # Add attributes with @ prefix
    if element.attrib:
        for key, value in element.attrib.items():
            result[f'@{key}'] = value
    
    # Process child elements
    children = list(element)
    
    if not children:
        # Leaf node - return text content
        text = element.text
        if text and text.strip():
            if result:  # Has attributes
                result['#text'] = text.strip()
                return result
            else:
                return text.strip()
        elif result:  # Has attributes but no text
            return result
        else:
            return ""
    
    # Process children
    child_dict = {}
    for child in children:
        child_data = xml_to_dict(child)
        child_tag = child.tag
        
        # Handle repeated elements (convert to array)
        if child_tag in child_dict:
            # Convert to array if not already
            if not isinstance(child_dict[child_tag], list):
                child_dict[child_tag] = [child_dict[child_tag]]
            child_dict[child_tag].append(child_data)
        else:
            child_dict[child_tag] = child_data
    
    # Merge attributes and children
    result.update(child_dict)
    
    # Add text content if present
    if element.text and element.text.strip():
        result['#text'] = element.text.strip()
    
    return result


def convert_xml_file(xml_path: str, json_path: str, pretty: bool = True) -> bool:
    """
    Convert an XML file to JSON format.
    
    Args:
        xml_path: Path to input XML file
        json_path: Path to output JSON file
        pretty: Whether to format JSON with indentation
        
    Returns:
        True if successful, False otherwise
    """
    try:
        # Parse XML
        tree = ET.parse(xml_path)
        root = tree.getroot()
        
        # Convert to dictionary
        data = {root.tag: xml_to_dict(root)}
        
        # Write JSON
        with open(json_path, 'w', encoding='utf-8') as f:
            if pretty:
                json.dump(data, f, indent=2, ensure_ascii=False)
            else:
                json.dump(data, f, ensure_ascii=False)
        
        return True
        
    except ET.ParseError as e:
        print(f"XML Parse Error: {e}", file=sys.stderr)
        return False
    except Exception as e:
        print(f"Error: {e}", file=sys.stderr)
        return False


def convert_directory(directory: str, recursive: bool = True, skip_existing: bool = False) -> Dict[str, int]:
    """
    Convert all XML files in a directory to JSON.
    
    Args:
        directory: Directory to process
        recursive: Whether to process subdirectories
        skip_existing: Whether to skip files that already have JSON equivalents
        
    Returns:
        Dictionary with conversion statistics
    """
    stats = {
        'total': 0,
        'success': 0,
        'failed': 0,
        'skipped': 0
    }
    
    # Find all XML files
    path = Path(directory)
    pattern = '**/*.xml' if recursive else '*.xml'
    xml_files = list(path.glob(pattern))
    
    print(f"Found {len(xml_files)} XML files in {directory}")
    print()
    
    for xml_file in xml_files:
        stats['total'] += 1
        json_file = xml_file.with_suffix('.json')
        
        # Skip if JSON already exists
        if skip_existing and json_file.exists():
            print(f"SKIP: {xml_file.name} (JSON already exists)")
            stats['skipped'] += 1
            continue
        
        # Convert
        print(f"Converting: {xml_file.relative_to(path)}")
        if convert_xml_file(str(xml_file), str(json_file)):
            print(f"  ✓ Created: {json_file.name}")
            stats['success'] += 1
        else:
            print(f"  ✗ Failed: {xml_file.name}")
            stats['failed'] += 1
        print()
    
    return stats


def main():
    """Main entry point for the converter."""
    parser = argparse.ArgumentParser(
        description='Convert ElektroMania XML files to JSON format'
    )
    
    parser.add_argument(
        'input',
        help='Input XML file or directory'
    )
    
    parser.add_argument(
        'output',
        nargs='?',
        help='Output JSON file (required for single file conversion)'
    )
    
    parser.add_argument(
        '--batch',
        action='store_true',
        help='Batch convert all XML files in directory'
    )
    
    parser.add_argument(
        '--recursive',
        action='store_true',
        default=True,
        help='Recursively process subdirectories (default: True)'
    )
    
    parser.add_argument(
        '--skip-existing',
        action='store_true',
        help='Skip files that already have JSON equivalents'
    )
    
    parser.add_argument(
        '--compact',
        action='store_true',
        help='Output compact JSON (no indentation)'
    )
    
    args = parser.parse_args()
    
    # Batch mode
    if args.batch:
        if not os.path.isdir(args.input):
            print(f"Error: {args.input} is not a directory", file=sys.stderr)
            return 1
        
        print("=" * 80)
        print("ElektroMania XML to JSON Batch Converter")
        print("=" * 80)
        print()
        
        stats = convert_directory(
            args.input,
            recursive=args.recursive,
            skip_existing=args.skip_existing
        )
        
        print("=" * 80)
        print("Conversion Summary")
        print("=" * 80)
        print(f"Total files:    {stats['total']}")
        print(f"Successful:     {stats['success']}")
        print(f"Failed:         {stats['failed']}")
        print(f"Skipped:        {stats['skipped']}")
        print()
        
        return 0 if stats['failed'] == 0 else 1
    
    # Single file mode
    else:
        if not args.output:
            print("Error: Output file required for single file conversion", file=sys.stderr)
            print("Use --batch for directory conversion", file=sys.stderr)
            return 1
        
        if not os.path.isfile(args.input):
            print(f"Error: {args.input} not found", file=sys.stderr)
            return 1
        
        print(f"Converting: {args.input} -> {args.output}")
        
        if convert_xml_file(args.input, args.output, pretty=not args.compact):
            print("✓ Conversion successful")
            return 0
        else:
            print("✗ Conversion failed", file=sys.stderr)
            return 1


if __name__ == '__main__':
    sys.exit(main())

