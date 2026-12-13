# Сайт MyBestPhoto

Статичний сайт застосунку MyBestPhoto: головна сторінка (англійська й українська), підтримка (FAQ і контакти) та політика конфіденційності. Зроблено на шаблоні [Spectral від HTML5 UP](https://html5up.net/spectral), як і сайт Crypto Price Pro, у кольорах MyBestPhoto.

```
index.html          головна, англійська (Marketing URL і Support URL: #support)
uk/index.html       головна, українська
privacy.html        Privacy Policy (лише англійською)
static/css/main.css         шаблон Spectral, перефарбований у кольори бренду
static/css/mybestphoto.css  власні стилі: градієнт, екрани iPhone, тарифи, FAQ
media/images/<мова>/        екрани застосунку для блоків головної
media/favicon/              іконки з AppIcon.png
media/og-image.jpg          прев'ю для соцмереж і месенджерів (1200×630)
tools/make_og_image.swift   робить og-image.jpg
```

## Перегляд локально

```bash
python3 -m http.server 8767
```

Відкрити http://localhost:8767. Через `file://` посилання на `uk/` не відкриються: потрібен сервер.

## Публікація на GitHub Pages

1. Створити репозиторій на GitHub і надіслати туди цю гілку.
2. Settings → Pages → Deploy from a branch → `main`, папка `/ (root)`.
3. Адреси для App Store Connect:
   - Support URL: `https://<user>.github.io/<repo>/#support` (для української: `/uk/#support`);
   - Marketing URL: `https://<user>.github.io/<repo>/`;
   - Privacy Policy URL: `https://<user>.github.io/<repo>/privacy.html`.
4. Ці ж адреси вписати в `AppLinks.privacyPolicy` і `AppStore/metadata.md` репозиторію застосунку.

## Що лишилося (TODO)

- Посилання на App Store: кнопки «Download on the App Store» поки ведуть на `#`. Коли з'явиться Apple ID застосунку, замінити `href="#"` біля коментарів `TODO` в `index.html` і `uk/index.html` (по 2 місця).
- Після публікації можна зробити `og:image` абсолютною адресою: частина месенджерів не бере відносні.

## Як оновлювати

- **Політика конфіденційності.** Джерело тексту — `docs/privacy.html` у репозиторії застосунку. Якщо змінюєте одне, перенесіть зміни в інше.
- **Екрани.** Сирі знімки з `AppStore/screenshots/raw/iphone/<мова>/` репозиторію застосунку, зменшені до 598×1300:

  ```bash
  sips -s format jpeg -s formatOptions 80 -Z 1300 <raw>/results.png --out media/images/en/results.jpg
  ```

- **Прев'ю для соцмереж:**

  ```bash
  swift tools/make_og_image.swift <AppIcon.png> <raw>/iphone/en/results.png media/og-image.jpg
  ```
