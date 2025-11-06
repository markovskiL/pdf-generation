# PDF Styles Guide

## Complete reference for all CSS classes and how to use them

---

## 📄 Page Setup

```css
@page {
    margin: 2cm;
    size: A4;
}
```

**Available page sizes:**
- `A4` (default) - 210mm × 297mm
- `Letter` - 8.5in × 11in
- `Legal` - 8.5in × 14in
- Custom: `size: 210mm 297mm;`

---

## 🎨 Color Palette

The standard color scheme:

| Purpose | Color | Hex Code |
|---------|-------|----------|
| Primary (Blue) | Navy Blue | `#1e3a5f` |
| Success (Green) | Green | `#4CAF50` |
| Success Dark | Dark Green | `#2e7d32` |
| Warning (Yellow) | Gold | `#ffd700` |
| Warning Light | Light Yellow | `#fff9e6` |
| Error (Red) | Red | `#d32f2f` |
| Text | Dark Gray | `#333` |
| Text Light | Gray | `#666` |
| Background | Light Gray | `#f5f5f5` |

---

## 📦 Main Container Classes

### `.header`
Document header section (centered)
```html
<div class="header">
    <h1>DOCUMENT TITLE</h1>
    <p class="subtitle">Subtitle or date</p>
</div>
```

### `.company-box`
Gray box with blue left border for company info
```html
<div class="company-box">
    <h2>SECTION TITLE</h2>
    <p>Content here</p>
</div>
```

### `.section-title`
Major section header (blue background, white text)
```html
<div class="section-title">1. MAJOR SECTION</div>
```

### `.phase-title`
Phase/subsection header (light blue background)
```html
<div class="phase-title">PHASE 1: TITLE</div>
```

### `.subsection-title`
Minor section header (blue text, no background)
```html
<div class="subsection-title">Subsection Title</div>
```

### `.content`
Standard content wrapper with spacing
```html
<div class="content">
    <p>Your content here</p>
</div>
```

---

## 🎁 Special Boxes

### `.benefit-box`
Green-accented box for benefits/advantages
```html
<div class="benefit-box">
    <strong>Benefits:</strong>
    <ul>
        <li>Benefit one</li>
        <li>Benefit two</li>
    </ul>
</div>
```

### `.highlight-box`
Yellow-accented box for important notes
```html
<div class="highlight-box">
    <p><strong>Important:</strong> Special information</p>
</div>
```

### `.price-box`
Green box for pricing (centered, bold)
```html
<div class="price-box">
    TOTAL PRICE: €13,300<br>
    (thirteen thousand three hundred euros)
</div>
```

### `.bank-details`
Monospace font for bank information
```html
<div class="bank-details">
IBAN: MK07210701001860271<br>
SWIFT: TUTNMK22
</div>
```

---

## 📊 Tables

### Standard Table
```html
<table>
    <thead>
        <tr>
            <th>Column 1</th>
            <th>Column 2</th>
        </tr>
    </thead>
    <tbody>
        <tr>
            <td>Data 1</td>
            <td>Data 2</td>
        </tr>
    </tbody>
</table>
```

**Features:**
- Blue header row
- Alternating row colors
- Full width
- Borders on all cells

### `.payment-table`
Special table for payment schedules
```html
<table class="payment-table">
    <tr>
        <td class="label">30% advance</td>
        <td>€3,990</td>
    </tr>
</table>
```

**Features:**
- `.label` class = gray background, bold, 40% width
- No header row needed

---

## ✍️ Signature Section

```html
<div class="signature-section">
    <div class="signature-box">
        <h3>PARTY NAME</h3>
        <p>Signature:</p>
        <div class="signature-line"></div>
        <p style="margin-top: 30px;">Date:</p>
        <div class="signature-line"></div>
    </div>
    
    <div class="signature-box">
        <h3>PARTY NAME 2</h3>
        <p>Signature:</p>
        <div class="signature-line"></div>
        <p style="margin-top: 30px;">Date:</p>
        <div class="signature-line"></div>
    </div>
</div>
```

**Layout:** Two signature boxes side-by-side (45% width each)

---

## 📄 Page Breaks

### Force new page
```html
<div class="page-break"></div>
```

### Page break after element
```html
<div class="page-break-after">Content here</div>
<!-- New page starts after this -->
```

### Prevent breaks inside element
```html
<div class="no-break">
    <p>Keep this together</p>
    <p>On same page</p>
</div>
```

---

## 🛠️ Utility Classes

### Text Alignment
```html
<div class="text-center">Centered text</div>
<div class="text-right">Right-aligned text</div>
<div class="text-left">Left-aligned text</div>
```

### Indentation
```html
<div class="indent">Indented 20px</div>
<div class="double-indent">Indented 40px</div>
```

### Spacing

**Margin Top:**
```html
<div class="mt-small">10px top margin</div>
<div class="mt-medium">20px top margin</div>
<div class="mt-large">40px top margin</div>
```

**Margin Bottom:**
```html
<div class="mb-small">10px bottom margin</div>
<div class="mb-medium">20px bottom margin</div>
<div class="mb-large">40px bottom margin</div>
```

### Text Emphasis
```html
<span class="new-feature">NEW: Feature name</span>
<span class="important">Important text</span>
```

---

## 📝 Typography

### Standard Elements

**Headings:**
```html
<h1>Main Title (24pt)</h1>
<h2>Section Title (14pt)</h2>
<h3>Subsection (12pt)</h3>
```

**Lists:**
```html
<ul>
    <li>Bullet point</li>
</ul>

<ol>
    <li>Numbered item</li>
</ol>
```

**Emphasis:**
```html
<strong>Bold text</strong>
<em>Italic text</em>
```

---

## 🎯 Common Patterns

### Pattern 1: Section with Benefits
```html
<div class="section-title">SECTION NAME</div>

<div class="content">
    <p>Description of section...</p>
    
    <p><strong>What We Will Add:</strong></p>
    <ul>
        <li>Feature one</li>
        <li>Feature two</li>
    </ul>
</div>

<div class="benefit-box">
    <strong>Benefits:</strong>
    <ul>
        <li>Benefit one</li>
        <li>Benefit two</li>
    </ul>
</div>
```

### Pattern 2: Phase Description
```html
<div class="phase-title">PHASE 1: TITLE</div>
<p><strong>Duration:</strong> 2 weeks</p>

<div class="subsection-title">Overview</div>
<p>Phase description...</p>

<div class="subsection-title">Improvements</div>
<ul>
    <li>Improvement one</li>
    <li>Improvement two</li>
</ul>
```

### Pattern 3: Important Note
```html
<div class="highlight-box">
    <p><strong>Important Note:</strong></p>
    <p>Critical information that needs attention.</p>
    <ul>
        <li>Point one</li>
        <li>Point two</li>
    </ul>
</div>
```

---

## 🔧 Customization Tips

### Change Primary Color
Find all instances of `#1e3a5f` and replace with your brand color:
```css
.section-title {
    background-color: #YOUR-COLOR; /* Change here */
}
```

### Change Font
```css
body {
    font-family: 'Your Font', Arial, sans-serif;
}
```

### Adjust Margins
```css
@page {
    margin-top: 2.5cm;    /* Increase top */
    margin-bottom: 2.5cm; /* Increase bottom */
    margin-left: 2cm;     /* Keep sides */
    margin-right: 2cm;
}
```

### Add Logo
```html
<div class="header">
    <img src="logo.png" alt="Logo" style="max-width: 200px;">
    <h1>DOCUMENT TITLE</h1>
</div>
```

---

## 📚 Complete Example

```html
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="pdf-styles.css">
</head>
<body>

<!-- Header -->
<div class="header">
    <h1>PROPOSAL TITLE</h1>
    <p class="subtitle">Date: November 2025</p>
</div>

<!-- Company Info -->
<div class="company-box">
    <h2>YOUR COMPANY</h2>
    <p>Details here...</p>
</div>

<!-- Main Section -->
<div class="section-title">1. INTRODUCTION</div>

<div class="content">
    <p>Introduction text...</p>
</div>

<!-- Phase -->
<div class="phase-title">PHASE 1: SETUP</div>

<div class="subsection-title">What We Will Do</div>
<ul>
    <li>Task one</li>
    <li>Task two</li>
</ul>

<div class="benefit-box">
    <strong>Benefits:</strong>
    <ul>
        <li>Benefit one</li>
    </ul>
</div>

<!-- Pricing -->
<div class="section-title">2. PRICING</div>

<div class="price-box">
    TOTAL: €10,000
</div>

<!-- Signatures -->
<div class="page-break"></div>

<div class="signature-section">
    <div class="signature-box">
        <h3>YOUR COMPANY</h3>
        <p>Signature:</p>
        <div class="signature-line"></div>
    </div>
    
    <div class="signature-box">
        <h3>CLIENT</h3>
        <p>Signature:</p>
        <div class="signature-line"></div>
    </div>
</div>

</body>
</html>
```

---

## 🚀 Quick Start

1. **Copy** `pdf-styles.css` to your project
2. **Link** it in your HTML: `<link rel="stylesheet" href="pdf-styles.css">`
3. **Use** the classes from this guide
4. **Generate** PDF: `python3 generate_with_css.py`

---

## ❓ FAQ

**Q: Can I use my own colors?**  
A: Yes! Just replace the hex codes in the CSS file.

**Q: How do I add a header/footer to every page?**  
A: Use `@page` CSS:
```css
@page {
    @top-center {
        content: "Header Text";
    }
}
```

**Q: Can I use custom fonts?**  
A: Yes, but ensure they're installed on the system or use web-safe fonts.

**Q: How do I make tables not break across pages?**  
A: The CSS already includes `page-break-inside: avoid` for tables.

---

Ready to create professional PDFs! 🎉