# Business Proposal Template

A professional business proposal template with comprehensive styling for creating polished, print-ready proposal documents.

## Files

- **proposal.html** - Sample HTML demonstrating all available CSS classes
- **proposal.css** - Professional stylesheet with business-oriented styling

## Features

### Styling Components

- **Professional Headers** - Title and subtitle sections with elegant formatting
- **Company Information Boxes** - Styled containers for contact details
- **Section Titles** - Multiple levels of headers (section, phase, subsection)
- **Content Boxes** - Special boxes for benefits, highlights, pricing, and bank details
- **Tables** - Professional tables with alternating row colors
- **Signature Sections** - Pre-formatted signature blocks
- **Page Break Control** - Smart page break handling for print

### Color Scheme

- **Primary Blue**: `#1e3a5f` - Headers and accents
- **Success Green**: `#4CAF50` - Benefits and highlights
- **Warning Yellow**: `#ffd700` - Important notices

## Usage

1. Select this template when running `generate_sample.py`
2. Or modify `proposal.html` with your own content
3. Keep the CSS class names to maintain styling

## Customization

### Modifying Content

Edit `proposal.html` and replace the sample content with your own while keeping the class names intact.

### Changing Colors

Edit `proposal.css` and search for the color codes:
- `#1e3a5f` - Primary blue
- `#4CAF50` - Success green
- `#ffd700` - Warning yellow

### Adding New Sections

Use the existing CSS classes to build new sections:

```html
<div class="section-title">Your Section Title</div>
<div class="content">
    <p>Your content here...</p>
</div>
```

## Available CSS Classes

See [STYLE_GUIDE.md](STYLE_GUIDE.md) for complete documentation of all available CSS classes with examples and usage patterns.

### Quick Reference

**Headers:**
- `.header` - Main document header
- `.section-title` - Major sections (dark blue background)
- `.phase-title` - Sub-sections (light blue background)
- `.subsection-title` - Minor sections

**Boxes:**
- `.company-box` - Company information
- `.benefit-box` - Success/benefit highlights (green)
- `.highlight-box` - Important notices (yellow)
- `.price-box` - Pricing information (green background)
- `.bank-details` - Bank/payment details (monospace)

**Utilities:**
- `.text-center`, `.text-left`, `.text-right` - Text alignment
- `.indent`, `.double-indent` - Content indentation
- `.page-break` - Force page break
- `.no-break` - Prevent page break inside element

## Example Use Cases

- Business proposals
- Service agreements
- Project quotes
- Consulting contracts
- Partnership proposals
