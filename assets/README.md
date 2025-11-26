# Assets Directory

This directory contains all application assets:

## Structure
- `images/` - PNG, JPG images (logos, backgrounds, etc.)
- `icons/` - SVG or PNG icons
- `fonts/` - Custom font files

## Usage

After adding new assets:
1. Run `flutter pub get`
2. Run `flutter packages pub run build_runner build`
3. Use generated assets: `Assets.imagesLogo`, etc.

## Example
```dart
Image.asset(Assets.imagesLogo)
```
