# دليل الصوت (AstroCadet)

## الخطوات
1. نزّلي فولدر **astro_sound** من الدرايف (Download كـ zip) وفكيه، مثلاً في `C:\Users\You\Downloads\astro_sound`.
2. حطي `setup_audio.ps1` جنب `pubspec.yaml`، وشغلي من PowerShell في فولدر المشروع:
   ```powershell
   .\setup_audio.ps1 -Source "C:\Users\You\Downloads\astro_sound"
   ```
   السكريبت بيوزع الملفات لوحده:
   - مؤثرات (UI، أحداث، بناء، كلام، Sol) -> `assets/audio/sfx/`
   - مزيكا (start_menu، music_conjunction، win/lose) -> `assets/audio/music/` (بتتحول mp3 لو ffmpeg موجود، وبتتقص مقاطع الفوز/الخسارة)
   - الريح `wind1` -> `assets/audio/ambience/`
3. `flutter pub get` ثم شغلي التطبيق من جديد (مش Hot Reload، لأن في مكتبة صوت جديدة).

لو مش عايزة السكريبت: انسخي الملفات بإيدك لأي فولدر جوه `assets/audio/`. الكود بيلاقي الملف بالاسم من غير ما يهمه الفولدر أو الامتداد (wav/mp3/ogg).

## لو اتغير اسم ملف أو عايزة تبدلي ملف
كل الأسماء البديلة في أول `lib/audio/audio_service.dart` (قايمة `_aliases`).
مثلاً لو عايزة صوت الخسارة يبقى `game over 8-bit` بدل `lose music 3 - 1_0`، بدّلي ترتيبهم في `'jingle_lose'`.

## اللي لسه ناقص (مش موجود في الدرايف)
| الملف | الأهمية | بيحصل إيه دلوقتي |
|---|---|---|
| music_base_calm | مهم جداً (P1) | بيستخدم start_menu مكانه |
| music_base_tense، music_final_stretch، music_briefing | P2 | بيرجعوا لـ music_base_calm ثم start_menu |
| report_row (tick صفوف التقرير) | P2 | بيستخدم ui_hover_select |
| arrow_up / arrow_down | P3 | مش مستخدمين |
