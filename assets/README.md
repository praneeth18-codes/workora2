# assets/

Screenshots, branding, and marketing assets for **Workora**.

- `branding/workora_logo.svg` — Original Workora vector logo emblem.
- `screenshots/` — Real app screenshots used in `README.md`, changelog entries, and reviews.

## Expected Workora Screenshots

| # | File | Screen |
|---|---|---|
| 1 | `screenshots/01-home.png` | Home dashboard |
| 2 | `screenshots/02-learn.png` | Learn topics & filters |
| 3 | `screenshots/03-topic-details.png` | Topic details & lawful next steps |
| 4 | `screenshots/04-quiz.png` | Quiz screen |
| 5 | `screenshots/05-reference.png` | Official references |
| 6 | `screenshots/06-settings.png` | Settings |

## Capturing Screenshots (Windows PowerShell)

Run Workora in Chrome first (requires `flutter` on `PATH`):

```powershell
cd Source-Code
flutter run -d chrome --web-port=8080
```

Keep Chrome focused and maximized, then capture each screen:

```powershell
Add-Type -AssemblyName System.Windows.Forms,System.Drawing
$b = [System.Windows.Forms.Screen]::PrimaryScreen.Bounds
$bmp = New-Object System.Drawing.Bitmap $b.Width, $b.Height
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.CopyFromScreen($b.Location, [System.Drawing.Point]::Empty, $b.Size)
$bmp.Save("assets\screenshots\01-home.png")
```

This folder is for documentation only. Bundled runtime assets belong in `Source-Code/assets/` and must be registered in `Source-Code/pubspec.yaml`.
