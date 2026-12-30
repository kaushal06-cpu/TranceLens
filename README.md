# TraceLens AI — Local Preview

A privacy-first visual photo library prototype. This version runs in the browser and stores imported photographs in IndexedDB on the current device.

## Run locally

### Windows quick start

1. Extract the ZIP file.
2. Double-click `Start-TraceLens.bat`.
3. Your browser opens at http://127.0.0.1:4173. Keep the terminal window open while using the app.

### Option A: Python

```bash
cd tracelens-ai
python -m http.server 4173
```

Open http://localhost:4173

### Option B: Node.js

```bash
npx serve .
```

Open the URL printed by the command.

Camera access requires HTTPS or localhost and browser permission.

## Working in this preview

- Import JPG, PNG, and WEBP images (up to 20 MB each).
- Capture a photo using the device camera when browser permissions allow it.
- Store images locally in browser IndexedDB.
- Calculate SHA-256 file hashes for exact duplicate checks.
- Calculate lightweight average-hash and color-histogram fingerprints for image-level similarity ranking.
- Estimate blur/focus and brightness using canvas pixel analysis.
- Create manual photo collections and assign images to them.
- Export the local metadata index as JSON.
- Delete individual images or clear the local library.

## Important limitations

This preview does **not** include automatic face detection, face embeddings, same-person biometric clustering, object recognition, semantic AI search, or global web/social-platform search. The similarity score is an image-composition heuristic, not an identity score and not a calibrated probability. Quality metrics are heuristic and should not be treated as a definitive assessment. Photos remain in the current browser profile; clearing browser site data may remove them.

A production release would require a separately evaluated, properly licensed on-device or private-server model pipeline, authentication, encrypted storage, database-backed accounts, job processing, security review, and consent/privacy controls.
