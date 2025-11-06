#!/bin/bash

# PDF Generation System - macOS Quick Install Script
# This script automates the installation of all required dependencies

set -e  # Exit on error

echo "============================================================"
echo "PDF Generation System - macOS Quick Install"
echo "============================================================"
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to print colored output
print_success() {
    echo -e "${GREEN}✓${NC} $1"
}

print_error() {
    echo -e "${RED}✗${NC} $1"
}

print_info() {
    echo -e "${YELLOW}ℹ${NC} $1"
}

# Check if running on macOS
if [[ "$OSTYPE" != "darwin"* ]]; then
    print_error "This script is for macOS only"
    exit 1
fi

print_success "Running on macOS"
echo ""

# Step 1: Check/Install Homebrew
echo "Step 1: Checking Homebrew..."
if command -v brew &> /dev/null; then
    print_success "Homebrew is already installed"
    BREW_PATH=$(which brew)
else
    print_info "Homebrew not found. Installing..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

    # Add Homebrew to PATH for Apple Silicon
    if [[ $(uname -m) == "arm64" ]]; then
        echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
        eval "$(/opt/homebrew/bin/brew shellenv)"
        BREW_PATH="/opt/homebrew/bin/brew"
    else
        BREW_PATH="/usr/local/bin/brew"
    fi
    print_success "Homebrew installed"
fi
echo ""

# Step 2: Install system dependencies
echo "Step 2: Installing system dependencies..."
print_info "This may take a few minutes..."

PACKAGES="pango gdk-pixbuf libffi"
MISSING_PACKAGES=""

for package in $PACKAGES; do
    if $BREW_PATH list $package &> /dev/null; then
        print_success "$package is already installed"
    else
        MISSING_PACKAGES="$MISSING_PACKAGES $package"
    fi
done

if [ -n "$MISSING_PACKAGES" ]; then
    print_info "Installing:$MISSING_PACKAGES"
    $BREW_PATH install $MISSING_PACKAGES
    print_success "System dependencies installed"
else
    print_success "All system dependencies already installed"
fi
echo ""

# Step 3: Check Python
echo "Step 3: Checking Python..."
if command -v python3 &> /dev/null; then
    PYTHON_VERSION=$(python3 --version | cut -d' ' -f2)
    print_success "Python $PYTHON_VERSION is installed"
else
    print_error "Python 3 is not installed"
    print_info "Installing Python 3..."
    $BREW_PATH install python3
    print_success "Python 3 installed"
fi
echo ""

# Step 4: Install Python packages
echo "Step 4: Installing Python packages..."
print_info "Installing WeasyPrint and dependencies..."

# Check if WeasyPrint is already installed
if python3 -c "import weasyprint" 2>/dev/null; then
    print_success "WeasyPrint is already installed"
else
    pip3 install --user weasyprint
    print_success "WeasyPrint installed"
fi
echo ""

# Step 5: Verify installation
echo "Step 5: Verifying installation..."

# Set library paths and test WeasyPrint
export DYLD_LIBRARY_PATH="/opt/homebrew/lib:$DYLD_LIBRARY_PATH"
export DYLD_FALLBACK_LIBRARY_PATH="/opt/homebrew/lib:/usr/local/lib:/usr/lib"

if python3 -c "import os; os.environ['DYLD_LIBRARY_PATH']='/opt/homebrew/lib'; from weasyprint import HTML; print('OK')" 2>/dev/null | grep -q "OK"; then
    print_success "WeasyPrint is working correctly"
else
    print_error "WeasyPrint verification failed"
    echo ""
    print_info "This might be a temporary issue. Try running the script again."
    exit 1
fi
echo ""

# Step 6: Create output directory
echo "Step 6: Setting up directories..."
mkdir -p output
print_success "Output directory created"
echo ""

# Step 7: Generate test PDF
echo "Step 7: Testing PDF generation..."
if [ -f "templates/proposal/proposal.html" ] && [ -f "templates/proposal/proposal.css" ]; then
    print_info "Generating a test PDF..."

    python3 <<EOF
import os
os.environ['DYLD_LIBRARY_PATH'] = '/opt/homebrew/lib'
os.environ['DYLD_FALLBACK_LIBRARY_PATH'] = '/opt/homebrew/lib:/usr/local/lib:/usr/lib'

from weasyprint import HTML, CSS

try:
    with open('templates/proposal/proposal.html', 'r') as f:
        html_content = f.read()

    HTML(string=html_content, base_url='templates/proposal').write_pdf(
        'output/test-installation.pdf',
        stylesheets=[CSS(filename='templates/proposal/proposal.css')]
    )
    print('PDF_SUCCESS')
except Exception as e:
    print(f'PDF_ERROR: {e}')
EOF

    if [ -f "output/test-installation.pdf" ]; then
        FILE_SIZE=$(du -h "output/test-installation.pdf" | cut -f1)
        print_success "Test PDF generated successfully (${FILE_SIZE})"
        print_info "Location: output/test-installation.pdf"
    else
        print_error "Test PDF generation failed"
    fi
else
    print_info "Template files not found, skipping test PDF generation"
fi
echo ""

# Final instructions
echo "============================================================"
echo "Installation Complete!"
echo "============================================================"
echo ""
print_success "All dependencies are installed and configured"
echo ""
echo "Next steps:"
echo "  1. Run the PDF generator:"
echo "     python3 generate_sample.py"
echo ""
echo "  2. View the test PDF (if generated):"
echo "     open output/test-installation.pdf"
echo ""
echo "Note: Library paths are automatically configured in generate_sample.py"
echo ""
print_info "If you encounter any issues, refer to README.md for troubleshooting"
echo ""
