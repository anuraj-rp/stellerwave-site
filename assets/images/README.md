# Image Assets for Stellerwave Studio

This directory should contain the following images for the website:

## Logo and Branding
- `stellerwave-logo.png` - Main logo (transparent background)
- `stellerwave-logo-white.png` - White version for dark backgrounds  
- `favicon.ico` - Website favicon

## Portfolio Images  
- `portfolio/luxury-real-estate-thumb.jpg` - Real estate project thumbnail
- `portfolio/wedding-coverage-thumb.jpg` - Wedding project thumbnail
- `portfolio/tech-commercial-thumb.jpg` - Commercial project thumbnail

## Team Photos
- `team-pilot-1.jpg` - Lead pilot photo
- `team-editor-1.jpg` - Video editor photo
- `about-team.jpg` - Group team photo

## Instagram Placeholder Images
- `placeholder-ig-1.jpg` through `placeholder-ig-6.jpg` - Instagram feed placeholders

## Image Specifications

### Logo Files
- Format: PNG with transparency
- Size: 200x60px (optimal for header)
- High-resolution version: 400x120px for retina displays

### Portfolio Thumbnails
- Format: JPG
- Aspect Ratio: 16:9 
- Size: 800x450px minimum
- Optimized for web (under 200KB each)

### Team Photos
- Format: JPG
- Size: 400x400px (square for team grid)
- Professional headshots with clean backgrounds

### Instagram Placeholders
- Format: JPG
- Size: 600x600px (square format)
- Aerial/drone photography themed content

## Image Optimization Tips

1. **Compression**: Use tools like TinyPNG or ImageOptim
2. **WebP Format**: Consider providing WebP versions for better performance
3. **Responsive Images**: Create multiple sizes (sm, md, lg) if needed
4. **Alt Text**: Ensure all images have descriptive alt attributes

## Usage in Code

Images are referenced using Jekyll's relative URL helper:
```liquid
<img src="{{ '/assets/images/stellerwave-logo.png' | relative_url }}" alt="Stellerwave Studio">
```

## Copyright Notice

Ensure all images used have proper licensing for commercial website use. Stock photos should be properly licensed or use royalty-free alternatives.