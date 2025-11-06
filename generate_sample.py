#!/usr/bin/env python3
"""
Generate a PDF using HTML and CSS templates
"""

import os
import sys
import glob

# Set library paths for macOS Homebrew
os.environ['DYLD_LIBRARY_PATH'] = '/opt/homebrew/lib'
os.environ['DYLD_FALLBACK_LIBRARY_PATH'] = '/opt/homebrew/lib:/usr/local/lib:/usr/lib'

from weasyprint import HTML, CSS


def get_available_templates():
    """
    Get list of available template folders in templates/ directory
    Each folder should contain matching .html and .css files
    """
    templates_dir = "templates"
    if not os.path.exists(templates_dir):
        return []

    templates = []

    # Look for subdirectories in templates/
    for item in os.listdir(templates_dir):
        item_path = os.path.join(templates_dir, item)
        if os.path.isdir(item_path):
            # Check if folder contains matching HTML and CSS files
            html_file = os.path.join(item_path, f"{item}.html")
            css_file = os.path.join(item_path, f"{item}.css")

            if os.path.exists(html_file) and os.path.exists(css_file):
                templates.append(item)

    return sorted(templates)


def display_templates(templates):
    """
    Display available templates to user
    """
    print("Available Templates:")
    print("-" * 60)
    for i, template in enumerate(templates, 1):
        print(f"  {i}. {template}")
    print()
    print("  0. Use custom HTML and CSS files")
    print("-" * 60)


def get_versioned_filename(base_path):
    """
    Get a versioned filename if the file already exists
    """
    if not os.path.exists(base_path):
        return base_path

    # Split the path into directory, name, and extension
    directory = os.path.dirname(base_path)
    filename = os.path.basename(base_path)
    name, ext = os.path.splitext(filename)

    counter = 1
    while True:
        versioned_path = os.path.join(directory, f"{name}({counter}){ext}")
        if not os.path.exists(versioned_path):
            return versioned_path
        counter += 1


def generate_pdf():
    """
    Main PDF generation function with template selection
    """
    print("=" * 60)
    print("Professional PDF Generator")
    print("=" * 60)
    print()

    # Ensure required directories exist
    os.makedirs("output", exist_ok=True)
    os.makedirs("templates", exist_ok=True)

    # Get available templates
    templates = get_available_templates()

    if not templates:
        print("⚠️  No templates found in 'templates/' folder!")
        print()
        print("📝 Note: To add custom templates:")
        print("   1. Create a folder in 'templates/' (e.g., templates/invoice/)")
        print("   2. Add matching HTML and CSS files with the folder name")
        print("      Example: templates/invoice/invoice.html")
        print("               templates/invoice/invoice.css")
        print()
        use_custom = True
    else:
        # Display templates
        display_templates(templates)

        # Get user choice
        while True:
            choice = input("Select template number (or 0 for custom): ").strip()
            if choice.isdigit():
                choice_num = int(choice)
                if choice_num == 0:
                    use_custom = True
                    break
                elif 1 <= choice_num <= len(templates):
                    selected_template = templates[choice_num - 1]
                    html_file = f"templates/{selected_template}/{selected_template}.html"
                    css_file = f"templates/{selected_template}/{selected_template}.css"
                    use_custom = False
                    break
            print("❌ Invalid choice. Please try again.")

        print()

    # If custom, ask for folder name
    if use_custom:
        print("📝 Custom Template Mode")
        print("   Your template should be in: templates/[folder-name]/")
        print("   With files: [folder-name].html and [folder-name].css")
        print()

        folder_name = input("Enter template folder name: ").strip()
        if not folder_name:
            print("❌ ERROR: Folder name required")
            return False

        html_file = f"templates/{folder_name}/{folder_name}.html"
        css_file = f"templates/{folder_name}/{folder_name}.css"

        print()

    # Generate output filename
    base_name = os.path.splitext(os.path.basename(html_file))[0]
    pdf_file = f"output/{base_name}-output.pdf"

    # Get versioned filename if file exists
    pdf_file = get_versioned_filename(pdf_file)

    print(f"Configuration:")
    print(f"  HTML: {html_file}")
    print(f"  CSS:  {css_file}")
    print(f"  Output: {pdf_file}")
    print()

    # Check if files exist
    if not os.path.exists(html_file):
        print(f"❌ ERROR: HTML file not found: {html_file}")
        return False

    if not os.path.exists(css_file):
        print(f"❌ ERROR: CSS file not found: {css_file}")
        return False

    try:
        print("🔄 Generating PDF...")

        # Read HTML content
        with open(html_file, 'r', encoding='utf-8') as f:
            html_content = f.read()

        # Generate PDF with external CSS
        HTML(string=html_content, base_url='templates').write_pdf(
            pdf_file,
            stylesheets=[CSS(filename=css_file)]
        )

        # Check output file size
        file_size = os.path.getsize(pdf_file)
        file_size_kb = file_size / 1024

        print()
        print("✅ SUCCESS!")
        print(f"   PDF generated: {pdf_file}")
        print(f"   File size: {file_size_kb:.2f} KB")
        print()
        print("🎉 Your PDF is ready!")
        print()

        return True

    except Exception as e:
        print()
        print(f"❌ ERROR: Failed to generate PDF")
        print(f"   {str(e)}")
        print()
        return False


if __name__ == "__main__":
    # Check if WeasyPrint is installed
    try:
        import weasyprint
        print("✓ WeasyPrint is installed")
        print()
    except ImportError:
        print("❌ WeasyPrint is NOT installed")
        print()
        print("Please install it with:")
        print("   pip3 install weasyprint")
        print()
        exit(1)

    # Generate the PDF
    success = generate_pdf()

    # Exit code
    exit(0 if success else 1)
