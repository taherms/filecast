# ✦ FileCast

Present PDFs, photos, video, audio and documents from any phone, live on a PC — even on different networks. No install, no account: open the same page on both devices, enter the same room password (or scan the QR shown on the PC), and present.

**Live app:** https://taherms.github.io/filecast/

## Features
- PDFs with continuous scrolling, page/zoom sync, search, outline, thumbnails
- Images, video & audio with synced play/pause/seek
- Word (.docx), Excel (.xlsx), PowerPoint (.pptx), text/CSV/HTML
- Multiple files as top chips, instant switching, PC-side caching
- Lazy preview/poster for big images & videos; resumable large transfers
- QR auto-connect, manual 🔄 reconnect, freeze / blank / laser pointer
- 🎤 Multi-presenter: one active presenter casts, others wait; after Release control, whoever taps Take control first becomes active and can continue the same file or cast a new one
- 🖊️ Mark on any file (pen, highlighter, text, shapes, eraser) synced live to the PC
- ✏️ Blank board page with backgrounds (ivory/white/lined/grid/dots/chalkboard/black), pen colours & sizes
- 📌 PDF annotations/markings already in the file shown without flattening
- End-to-end encrypted room (password-derived AES-GCM over public MQTT relays)
- Fatemi / Dawoodi Bohra emerald-gold-ivory design, installable PWA

## How to use
1. On the PC open the app, enter a room password, tap **This is the PC — Display**. A QR appears.
2. Scan the QR with the phone (connects directly), or open the app on the phone, enter the same password, tap **This is the phone — Presenter**.
3. Tap **＋ Files**, pick your files, and present. The PC shows everything live.

## Always-on Windows display
Keep a Windows PC permanently ready as the Display:
1. Open the app in Edge, enter the room password, tick **Remember password & role on this device**, tap **This is the PC — Display** once.
2. Download and run [`FileCast-Always-On-Windows.bat`](FileCast-Always-On-Windows.bat) once — it adds a Startup shortcut opening FileCast full-screen (Edge kiosk) at every Windows sign-in and stops screen/PC sleep while plugged in.
3. After that, just connect from the phone (QR or same password): the PC screen opens automatically. Exit kiosk with **Alt+F4**.

Developed by **Taher Shabbiri — Hakimi iTech, Mississauga, Canada**.
