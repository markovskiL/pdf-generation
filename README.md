# PDF Generation with WeasyPrint

A professional PDF generation system using HTML, CSS, and WeasyPrint. This project demonstrates how to create beautiful, print-ready PDFs from HTML templates with external CSS styling.

## Table of Contents

- [Overview](#overview)
- [System Requirements](#system-requirements)
- [Installation](#installation)
  - [macOS Setup](#macos-setup)
  - [Linux Setup](#linux-setup)
  - [Windows Setup](#windows-setup)
- [Quick Start](#quick-start)
- [Project Structure](#project-structure)
- [How It Works](#how-it-works)
- [Customization](#customization)
- [Troubleshooting](#troubleshooting)
- [Advanced Usage](#advanced-usage)

## Overview

This project provides a complete solution for generating professional PDFs from HTML templates. It includes:

- **Professional CSS stylesheet** optimized for PDF generation
- **Sample HTML template** demonstrating all available styles
- **Python scripts** for generating PDFs
- **Complete examples** of business documents (proposals, invoices, reports)

### Key Features

- ✅ Clean separation of content (HTML) and styling (CSS)
- ✅ Professional, print-ready layouts
- ✅ Page break control and optimization
- ✅ Multiple styling components (tables, boxes, headers, signatures)
- ✅ A4 page formatting with proper margins
- ✅ Reusable CSS classes for consistent styling

## System Requirements

- **Python**: 3.7 or higher
- **Operating System**: macOS, Linux, or Windows
- **Package Manager**:
  - macOS: Homebrew
  - Linux: apt, yum, or pacman
  - Windows: Not required (use pre-built binaries)

## Installation

WeasyPrint requires both Python packages and system-level libraries. The installation process varies by operating system.

### macOS Setup

#### Quick Install (Recommended)

Run the automated install script that handles everything for you:

```bash
chmod +x install-macos.sh
./install-macos.sh
```

This script will:
- ✅ Install Homebrew (if needed)
- ✅ Install all system dependencies (pango, gdk-pixbuf, libffi)
- ✅ Install WeasyPrint Python package
- ✅ Verify the installation
- ✅ Generate a test PDF

#### Manual Installation

If you prefer to install manually:

**Step 1: Install Homebrew (if not already installed)**

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

**Step 2: Install System Dependencies**

WeasyPrint requires several system libraries for rendering:

```bash
# Install required libraries
/opt/homebrew/bin/brew install pango gdk-pixbuf libffi

# Optional but recommended for better font support
/opt/homebrew/bin/brew install fontconfig freetype harfbuzz
```

**What these libraries do:**
- **pango**: Text layout and rendering engine
- **gdk-pixbuf**: Image loading and manipulation
- **libffi**: Foreign Function Interface library
- **fontconfig**: Font configuration and customization
- **freetype**: Font rendering
- **harfbuzz**: Text shaping engine

#### Step 3: Install Python Package

```bash
pip3 install weasyprint
```

#### Step 4: Configure Library Paths

On macOS, you need to tell Python where to find the Homebrew libraries. This is automatically handled in the provided scripts, but if you're writing your own:

```python
import os
os.environ['DYLD_LIBRARY_PATH'] = '/opt/homebrew/lib'
os.environ['DYLD_FALLBACK_LIBRARY_PATH'] = '/opt/homebrew/lib:/usr/local/lib:/usr/lib'

from weasyprint import HTML, CSS
```

#### Step 5: Verify Installation

```bash
python3 -c "import os; os.environ['DYLD_LIBRARY_PATH']='/opt/homebrew/lib'; from weasyprint import HTML; print('✅ WeasyPrint is working!')"
```

### Linux Setup

#### Ubuntu/Debian

```bash
# Install system dependencies
sudo apt-get update
sudo apt-get install -y \
    python3-pip \
    python3-cffi \
    python3-brotli \
    libpango-1.0-0 \
    libpangoft2-1.0-0 \
    libgdk-pixbuf2.0-0 \
    libffi-dev \
    shared-mime-info

# Install WeasyPrint
pip3 install weasyprint
```

#### Fedora/RHEL/CentOS

```bash
# Install system dependencies
sudo yum install -y \
    python3-pip \
    python3-cffi \
    pango \
    gdk-pixbuf2 \
    libffi-devel

# Install WeasyPrint
pip3 install weasyprint
```

#### Arch Linux

```bash
# Install system dependencies
sudo pacman -S \
    python-pip \
    pango \
    gdk-pixbuf2 \
    libffi

# Install WeasyPrint
pip3 install weasyprint
```

### Windows Setup

#### Option 1: Using GTK3 Installer (Recommended)

1. Download and install GTK3 runtime from: https://github.com/tschoonj/GTK-for-Windows-Runtime-Environment-Installer/releases
2. Install Python 3.7+ from https://www.python.org/downloads/
3. Install WeasyPrint:

```bash
pip install weasyprint
```

#### Option 2: Using MSYS2

1. Install MSYS2 from https://www.msys2.org/
2. Open MSYS2 terminal and run:

```bash
pacman -S mingw-w64-x86_64-python3 mingw-w64-x86_64-gtk3 mingw-w64-x86_64-python-pip
pip install weasyprint
```

## Quick Start

### 1. Clone the Repository

```bash
git clone https://github.com/markovskiL/pdf-generation.git
cd pdf-generation
```

### 2. Install Dependencies (macOS)

```bash
chmod +x install-macos.sh
./install-macos.sh
```

This will install everything and generate a test PDF automatically!

### 3. Generate Your First PDF

```bash
python3 generate_sample.py
```

The script will show you available templates:
```
Available Templates:
------------------------------------------------------------
  1. proposal

  0. Use custom HTML and CSS files
------------------------------------------------------------
Select template number (or 0 for custom): 1
```

Just type `1` and press Enter to use the proposal template.

### 4. View the Output

```bash
open output/proposal-output.pdf  # macOS
xdg-open output/proposal-output.pdf  # Linux
start output\proposal-output.pdf  # Windows
```

## Project Structure

```
pdf-generation/
├── README.md                 # This file
├── .gitignore               # Git ignore rules (excludes output/ folder)
├── install-macos.sh         # Quick install script for macOS
├── generate_sample.py       # Interactive PDF generation script
├── templates/               # Template directory
│   └── proposal/            # Business proposal template
│       ├── proposal.html    # HTML template
│       ├── proposal.css     # CSS stylesheet
│       ├── README.md        # Template documentation
│       └── STYLE_GUIDE.md   # CSS class reference
└── output/                  # Generated PDFs (not tracked by git)
    └── *.pdf                # Your generated PDFs
```

### File Descriptions

#### `install-macos.sh`
Automated installation script for macOS that:
- Checks and installs Homebrew if needed
- Installs all system dependencies (pango, gdk-pixbuf, libffi)
- Installs WeasyPrint Python package
- Verifies the installation works
- Generates a test PDF

#### `generate_sample.py`
Interactive PDF generation script. Features:
- Template selection from `templates/` folder
- Automatic library path configuration for macOS
- File versioning to prevent overwrites (adds numbers in parentheses)
- All PDFs saved to `output/` directory
- File size reporting and error handling

#### `templates/proposal/`
Business proposal template with:
- **proposal.html**: Complete example showcasing all CSS classes
- **proposal.css**: Professional stylesheet optimized for business documents
- **README.md**: Template-specific documentation and usage guide
- **STYLE_GUIDE.md**: Complete CSS class reference with examples

## How It Works

### The PDF Generation Process

```
HTML Content + CSS Stylesheet → WeasyPrint → PDF Document
```

1. **HTML Template**: Contains your content structure
2. **CSS Stylesheet**: Defines how content should look
3. **WeasyPrint**: Renders HTML/CSS to PDF format
4. **Output**: Professional, print-ready PDF

### Key Technologies

#### WeasyPrint
- Converts HTML/CSS to PDF
- Supports CSS Paged Media (page breaks, margins, etc.)
- Uses system fonts and can embed custom fonts
- Handles images, tables, and complex layouts

#### Pango
- Text layout engine used by WeasyPrint
- Handles font rendering, text shaping, and layout
- Provides internationalization support

#### Cairo
- 2D graphics library for rendering
- Creates the actual PDF output
- Handles vector graphics and text

## Customization

### Creating Your Own PDF

#### Method 1: Using the Interactive Script

1. Create your HTML file (e.g., `my-document.html`)
2. Run the script: `python3 generate_sample.py`
3. When prompted, enter your HTML filename: `my-document.html`
4. When prompted for CSS, press Enter to use the default `sample.css`
5. Your PDF will be generated at `output/my-document-output.pdf`

#### Method 2: Modify the Sample HTML

1. Open `sample.html` in a text editor
2. Replace content with your own
3. Keep the CSS class names to maintain styling
4. Run: `python3 generate_sample.py` (press Enter twice for defaults)
5. Find your PDF at: `output/sample-output.pdf`

#### Method 3: Create Your Own Script

```python
#!/usr/bin/env python3
import os
os.environ['DYLD_LIBRARY_PATH'] = '/opt/homebrew/lib'  # macOS only

from weasyprint import HTML, CSS

# Ensure output directory exists
os.makedirs('output', exist_ok=True)

# Read your HTML
with open('my-document.html', 'r', encoding='utf-8') as f:
    html_content = f.read()

# Generate PDF with external CSS
HTML(string=html_content, base_url='.').write_pdf(
    'output/my-output.pdf',
    stylesheets=[CSS(filename='sample.css')]
)

print("✅ PDF generated at output/my-output.pdf!")
```

### Available CSS Classes

See [STYLE_GUIDE.md](STYLE_GUIDE.md) for complete documentation. Quick reference:

#### Headers
- `.header` - Main document header
- `.section-title` - Major section headers (dark blue background)
- `.phase-title` - Sub-section headers (light blue background)
- `.subsection-title` - Minor section headers

#### Content Boxes
- `.company-box` - Company/contact information
- `.benefit-box` - Success/benefit highlights (green accent)
- `.highlight-box` - Important notices (yellow accent)
- `.price-box` - Pricing information (green background)
- `.bank-details` - Bank/payment details (monospace font)

#### Tables
- `table` - Standard table styling
- `.payment-table` - Special payment table format

#### Utilities
- `.text-center`, `.text-left`, `.text-right` - Text alignment
- `.indent`, `.double-indent` - Content indentation
- `.mt-small`, `.mt-medium`, `.mt-large` - Top margins
- `.mb-small`, `.mb-medium`, `.mb-large` - Bottom margins
- `.page-break` - Force page break before element
- `.no-break` - Prevent page break inside element

### Customizing Colors

Edit `sample.css` to change the color scheme:

```css
/* Primary blue color - used in headers and accents */
#1e3a5f → Your preferred color

/* Success/benefit color - green accents */
#4CAF50 → Your preferred color

/* Warning/highlight color - yellow accents */
#ffd700 → Your preferred color
```

### Custom Fonts

WeasyPrint supports custom fonts via `@font-face`:

```css
@font-face {
    font-family: 'CustomFont';
    src: url('fonts/CustomFont.ttf');
}

body {
    font-family: 'CustomFont', sans-serif;
}
```

## Troubleshooting

### Common Issues and Solutions

#### Issue: "cannot load library 'libgobject-2.0-0'"

**Cause**: System libraries not found by Python

**Solutions**:

1. **Verify libraries are installed**:
   ```bash
   # macOS
   ls /opt/homebrew/lib/libgobject*

   # Linux
   ldconfig -p | grep libgobject
   ```

2. **Set library path** (macOS):
   ```python
   import os
   os.environ['DYLD_LIBRARY_PATH'] = '/opt/homebrew/lib'
   ```

3. **Reinstall WeasyPrint**:
   ```bash
   pip3 uninstall weasyprint
   pip3 install --no-cache-dir weasyprint
   ```

#### Issue: "OSError: dlopen() failed to load a library: cairo"

**Cause**: Cairo library missing or not found

**Solution**:
```bash
# macOS
brew install cairo

# Ubuntu/Debian
sudo apt-get install libcairo2

# Fedora
sudo yum install cairo
```

#### Issue: Fonts not displaying correctly

**Causes**:
- Font not installed on system
- Font name misspelled in CSS
- Font file path incorrect

**Solutions**:

1. **Use system fonts**:
   ```css
   font-family: Arial, Helvetica, sans-serif;
   ```

2. **Install fonts system-wide** (macOS):
   ```bash
   cp font.ttf ~/Library/Fonts/
   ```

3. **Embed fonts in CSS**:
   ```css
   @font-face {
       font-family: 'MyFont';
       src: url('file:///absolute/path/to/font.ttf');
   }
   ```

#### Issue: Images not appearing in PDF

**Causes**:
- Incorrect image path
- Image format not supported
- Base URL not set correctly

**Solutions**:

1. **Use absolute paths**:
   ```html
   <img src="file:///Users/username/project/image.png">
   ```

2. **Set base URL in Python**:
   ```python
   HTML(string=html_content, base_url='/Users/username/project/').write_pdf('output.pdf')
   ```

3. **Use supported formats**: PNG, JPEG, GIF, SVG

#### Issue: PDF generated but content is cut off

**Cause**: Page size or margin issues

**Solution**: Adjust `@page` rule in CSS:
```css
@page {
    size: A4;
    margin: 2cm;  /* Adjust as needed */
}
```

#### Issue: Table splits awkwardly across pages

**Solution**: Use page break controls:
```css
table {
    page-break-inside: avoid;  /* Prevent table from splitting */
}

tr {
    page-break-inside: avoid;  /* Keep rows together */
}
```

#### Issue: WeasyPrint is slow

**Causes**:
- Large images
- Complex CSS
- Many pages

**Solutions**:

1. **Optimize images**: Reduce size/resolution
2. **Simplify CSS**: Remove unused rules
3. **Use caching**: Cache generated PDFs
4. **Consider pagination**: Generate pages separately for very long documents

### Debug Mode

Enable detailed logging to diagnose issues:

```python
import logging
logging.basicConfig(level=logging.DEBUG)

from weasyprint import HTML, CSS
# ... rest of your code
```

### Getting Help

If you encounter issues:

1. **Check WeasyPrint docs**: https://doc.courtbouillon.org/weasyprint/
2. **Verify installation**: Follow the official installation guide
3. **Check GitHub issues**: https://github.com/Kozea/WeasyPrint/issues
4. **Test with minimal example**:
   ```python
   from weasyprint import HTML
   HTML(string='<h1>Test</h1>').write_pdf('test.pdf')
   ```

## Advanced Usage

### Generating Multiple PDFs

```python
import os
os.environ['DYLD_LIBRARY_PATH'] = '/opt/homebrew/lib'

from weasyprint import HTML, CSS

# Load CSS once
stylesheet = CSS(filename='sample.css')

# Generate multiple PDFs
documents = [
    ('invoice-001.html', 'invoice-001.pdf'),
    ('invoice-002.html', 'invoice-002.pdf'),
    ('report.html', 'report.pdf'),
]

for html_file, pdf_file in documents:
    with open(html_file, 'r') as f:
        html_content = f.read()

    HTML(string=html_content, base_url='.').write_pdf(
        pdf_file,
        stylesheets=[stylesheet]
    )
    print(f"✅ Generated: {pdf_file}")
```

### Using Jinja2 Templates

For dynamic content generation:

```bash
pip3 install jinja2
```

```python
import os
os.environ['DYLD_LIBRARY_PATH'] = '/opt/homebrew/lib'

from jinja2 import Template
from weasyprint import HTML, CSS

# Load template
with open('template.html', 'r') as f:
    template = Template(f.read())

# Render with data
html_content = template.render(
    customer_name="John Doe",
    invoice_number="INV-001",
    items=[
        {'name': 'Product A', 'price': 100},
        {'name': 'Product B', 'price': 200},
    ]
)

# Generate PDF
HTML(string=html_content, base_url='.').write_pdf(
    'output/invoice.pdf',
    stylesheets=[CSS(filename='sample.css')]
)
```

### Password-Protected PDFs

WeasyPrint doesn't support PDF encryption directly, but you can use PyPDF2:

```bash
pip3 install PyPDF2
```

```python
from PyPDF2 import PdfReader, PdfWriter

# Generate PDF with WeasyPrint first
# ... (your WeasyPrint code)

# Then encrypt it
reader = PdfReader('output.pdf')
writer = PdfWriter()

for page in reader.pages:
    writer.add_page(page)

writer.encrypt('password123')

with open('output-encrypted.pdf', 'wb') as f:
    writer.write(f)
```

### Custom Page Headers/Footers

```css
@page {
    margin: 3cm 2cm;

    @top-center {
        content: "Confidential - Company Name";
        font-size: 9pt;
        color: #666;
    }

    @bottom-center {
        content: "Page " counter(page) " of " counter(pages);
        font-size: 9pt;
        color: #666;
    }
}
```

### Bookmarks and Table of Contents

```python
from weasyprint import HTML, CSS

html = HTML(filename='document.html')
pdf = html.render()

# Get bookmarks (from h1, h2, etc.)
bookmarks = pdf.make_bookmark_tree()
print(bookmarks)

pdf.write_pdf('output.pdf')
```

## Best Practices

### 1. **Separate Content from Style**
- Keep HTML for structure
- Keep CSS for presentation
- Use classes consistently

### 2. **Test Early and Often**
- Generate PDFs frequently during development
- Test on different page sizes
- Check page breaks

### 3. **Optimize for Print**
- Use print-friendly colors (avoid pure black #000)
- Set appropriate margins (2cm is standard)
- Consider bleed for professional printing

### 4. **Performance**
- Optimize images before adding to HTML
- Minimize CSS complexity
- Cache generated PDFs when possible

### 5. **Accessibility**
- Use semantic HTML
- Include alt text for images
- Maintain good contrast ratios

### 6. **Version Control**
- Keep templates in version control
- Document CSS class changes
- Maintain changelog

## Resources

- **WeasyPrint Documentation**: https://doc.courtbouillon.org/weasyprint/
- **CSS Paged Media**: https://www.w3.org/TR/css-page-3/
- **Pango Documentation**: https://docs.gtk.org/Pango/
- **HTML to PDF Guide**: https://weasyprint.org/samples/

## License

This project is open source and available for use in your own projects.

## Contributing

Feel free to submit issues, fork the repository, and create pull requests for any improvements.

---

**Last Updated**: November 6, 2025
**Author**: Leonardo Markovski
**WeasyPrint Version**: 66.0
