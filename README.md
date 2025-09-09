# Pixels Lite (Spring Boot + JSP)

A simple wallpaper gallery inspired by Pexels, built with Spring Boot, JSP, Bootstrap, HTML/CSS/JS.

## How to run (Eclipse)

1. **Import** → *Existing Maven Project* → select this folder.
2. Make sure you have **Java 17** installed and configured in Eclipse.
3. Right-click the project → **Run As** → *Spring Boot App* (or *Java Application*).
4. Open: http://localhost:8080

## Add your wallpapers

Put image files in these folders (create more if needed):

```
src/main/resources/static/images/cars
src/main/resources/static/images/wild-animals
src/main/resources/static/images/bikes
src/main/resources/static/images/city
```

Supported extensions: `.jpg`, `.jpeg`, `.png`, `.webp`

The app scans the folders on each start and shows the images in grids. Filenames are searchable.

## Project highlights

- Attractive dark UI with Bootstrap 5.
- Navbar with category links and search box.
- Category pages and search results show a responsive grid with **Download** buttons.
- Downloads are served via `/download?path=/images/...` to force file download.

## Customize

- Replace the yellow dot with your **logo** in `navbar` (see `logo-placeholder` CSS).
- Edit styles in `src/main/resources/static/css/styles.css`.
- Add/rename categories in `ImageService#categories()` and create matching folders under `static/images`.

---

© Pixels Lite — for learning purposes.
