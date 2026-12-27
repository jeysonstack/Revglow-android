# REVGlow

A premium car-wallpaper app for Android and iPhone.

## Product direction
- All car styles: JDM, luxury, supercars, classics, off-road and motorsport.
- Both cinematic video-style wallpapers and 3D animated scenes.
- Free collection plus premium catalogue.
- Dark, high-contrast visual identity with neon accents.

## Platform reality
- **Android:** supports true animated home-screen wallpapers through a native Android WallpaperService.
- **iPhone:** iOS does not provide an Android-style continuously running third-party home-screen wallpaper API. REVGlow will offer compatible Live Photo / lock-screen wallpaper exports where supported, plus still wallpapers. The app must explain this difference clearly.

## Architecture
- Flutter for the shared catalogue, discovery, previews, favourites and account experience.
- Native Android Kotlin integration for applying live wallpapers.
- Native iOS Swift integration for supported Live Photo export workflows.
- Asset delivery and premium entitlements will be added after the first functional prototype.

## Build status
- [x] Product direction agreed
- [x] Cross-platform architecture selected
- [x] Flutter app shell (initial discovery UI)
- [x] Starter catalogue, category filters and preview sheet
- [ ] Real wallpaper media and full-screen playback
- [ ] Android live wallpaper service
- [ ] iOS Live Photo export
- [ ] Premium access and purchases
- [ ] Device testing and store release

## Getting started
Install Flutter, then run:

    flutter pub get
    flutter run

The initial app shell is being built out in this repository.