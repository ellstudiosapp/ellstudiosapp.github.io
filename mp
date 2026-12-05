<!DOCTYPE html>
<html lang="id"><head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no">
  <title>PetaPikiran Studio — Pembuat Mind Map Interaktif</title>
  <style>
    /* ==========================================================================
       VARIABEL TEMA & RESET DASAR (100% Mandiri Tanpa Dependensi Eksternal)
       ========================================================================== */
    :root {
      --bg-canvas: #f8fafc;
      --dot-color: #cbd5e1;
      --bg-surface: rgba(255, 255, 255, 0.92);
      --bg-surface-solid: #ffffff;
      --bg-hover: #f1f5f9;
      --border-color: #e2e8f0;
      --text-primary: #0f172a;
      --text-secondary: #475569;
      --text-muted: #94a3b8;
      --accent: #4f46e5;
      --accent-hover: #4338ca;
      --accent-soft: #eef2ff;
      --danger: #ef4444;
      --danger-soft: #fef2f2;
      --success: #10b981;
      --shadow-sm: 0 1px 3px rgba(15, 23, 42, 0.08);
      --shadow-md: 0 8px 24px -4px rgba(15, 23, 42, 0.12), 0 2px 6px -1px rgba(15, 23, 42, 0.06);
      --shadow-lg: 0 20px 35px -10px rgba(15, 23, 42, 0.18);
      --node-bg: #ffffff;
      --node-border: #cbd5e1;
      --radius-sm: 8px;
      --radius-md: 12px;
      --radius-lg: 16px;
      --font-sans: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif;
    }

    body.dark-mode {
      --bg-canvas: #0b1120;
      --dot-color: #1e293b;
      --bg-surface: rgba(15, 23, 42, 0.92);
      --bg-surface-solid: #0f172a;
      --bg-hover: #1e293b;
      --border-color: #1e293b;
      --text-primary: #f8fafc;
      --text-secondary: #cbd5e1;
      --text-muted: #64748b;
      --accent: #6366f1;
      --accent-hover: #818cf8;
      --accent-soft: rgba(99, 102, 241, 0.18);
      --danger: #f87171;
      --danger-soft: rgba(239, 68, 68, 0.16);
      --success: #34d399;
      --shadow-sm: 0 1px 3px rgba(0, 0, 0, 0.4);
      --shadow-md: 0 10px 28px -4px rgba(0, 0, 0, 0.55);
      --shadow-lg: 0 22px 40px -10px rgba(0, 0, 0, 0.7);
      --node-bg: #1e293b;
      --node-border: #334155;
    }

    * {
      box-sizing: border-box;
      margin: 0;
      padding: 0;
      -webkit-tap-highlight-color: transparent;
    }

    html, body {
      width: 100%;
      height: 100%;
      overflow: hidden;
      font-family: var(--font-sans);
      background-color: var(--bg-canvas);
      color: var(--text-primary);
      user-select: none;
    }

    /* ==========================================================================
       HEADER / TOP NAVBAR MENGAMBANG
       ========================================================================== */
    .topbar {
      position: fixed;
      top: 12px;
      left: 12px;
      right: 12px;
      z-index: 50;
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 10px;
      padding: 8px 14px;
      background: var(--bg-surface);
      backdrop-filter: blur(12px);
      -webkit-backdrop-filter: blur(12px);
      border: 1px solid var(--border-color);
      border-radius: var(--radius-lg);
      box-shadow: var(--shadow-md);
      flex-wrap: wrap;
    }

    .brand-group {
      display: flex;
      align-items: center;
      gap: 10px;
      min-width: 0;
    }

    .brand-logo {
      width: 34px;
      height: 34px;
      border-radius: 10px;
      background: linear-gradient(135deg, #4f46e5, #06b6d4);
      display: flex;
      align-items: center;
      justify-content: center;
      color: #fff;
      flex-shrink: 0;
      box-shadow: 0 4px 10px rgba(79, 70, 229, 0.3);
    }

    .title-wrapper {
      display: flex;
      flex-direction: column;
      min-width: 0;
    }

    .project-title-input {
      font-size: 15px;
      font-weight: 700;
      color: var(--text-primary);
      background: transparent;
      border: 1px solid transparent;
      border-radius: 6px;
      padding: 2px 6px;
      width: 210px;
      max-width: 42vw;
      transition: all 0.15s ease;
    }

    .project-title-input:hover {
      background: var(--bg-hover);
    }

    .project-title-input:focus {
      outline: none;
      background: var(--bg-surface-solid);
      border-color: var(--accent);
    }

    .save-status {
      display: flex;
      align-items: center;
      gap: 5px;
      font-size: 11px;
      color: var(--text-secondary);
      padding-left: 6px;
    }

    .status-dot {
      width: 7px;
      height: 7px;
      border-radius: 50%;
      background: var(--success);
      display: inline-block;
    }

    .toolbar-actions {
      display: flex;
      align-items: center;
      gap: 6px;
      flex-wrap: wrap;
    }

    .btn {
      display: inline-flex;
      align-items: center;
      justify-content: center;
      gap: 6px;
      padding: 7px 11px;
      font-size: 12.5px;
      font-weight: 600;
      color: var(--text-primary);
      background: var(--bg-surface-solid);
      border: 1px solid var(--border-color);
      border-radius: var(--radius-sm);
      cursor: pointer;
      transition: all 0.15s ease;
      white-space: nowrap;
    }

    .btn:hover:not(:disabled) {
      background: var(--bg-hover);
      transform: translateY(-1px);
    }

    .btn:active:not(:disabled) {
      transform: translateY(0);
    }

    .btn:disabled {
      opacity: 0.45;
      cursor: not-allowed;
    }

    .btn-icon {
      padding: 7px;
    }

    .btn-primary {
      background: var(--accent);
      color: #ffffff;
      border-color: var(--accent);
    }

    .btn-primary:hover:not(:disabled) {
      background: var(--accent-hover);
      border-color: var(--accent-hover);
    }

    .btn-danger {
      color: var(--danger);
    }

    .btn-danger:hover:not(:disabled) {
      background: var(--danger-soft);
      border-color: var(--danger);
    }

    .divider-v {
      width: 1px;
      height: 22px;
      background: var(--border-color);
      margin: 0 2px;
    }

    /* Kotak Pencarian */
    .search-box {
      position: relative;
      display: flex;
      align-items: center;
    }

    .search-box svg {
      position: absolute;
      left: 9px;
      color: var(--text-muted);
      pointer-events: none;
    }

    .search-input {
      padding: 6px 10px 6px 29px;
      font-size: 12.5px;
      border-radius: var(--radius-sm);
      border: 1px solid var(--border-color);
      background: var(--bg-surface-solid);
      color: var(--text-primary);
      width: 150px;
      transition: width 0.2s ease, border-color 0.15s ease;
    }

    .search-input:focus {
      outline: none;
      width: 200px;
      border-color: var(--accent);
    }

    /* ==========================================================================
       TOOLBAR KIRI (AKSI NODE & TATA LETAK OTOMATIS)
       ========================================================================== */
    .side-toolbar {
      position: fixed;
      left: 12px;
      top: 50%;
      transform: translateY(-50%);
      z-index: 45;
      display: flex;
      flex-direction: column;
      gap: 6px;
      padding: 8px;
      background: var(--bg-surface);
      backdrop-filter: blur(12px);
      -webkit-backdrop-filter: blur(12px);
      border: 1px solid var(--border-color);
      border-radius: var(--radius-lg);
      box-shadow: var(--shadow-md);
    }

    .side-btn {
      position: relative;
      width: 38px;
      height: 38px;
      border-radius: 10px;
      border: 1px solid transparent;
      background: transparent;
      color: var(--text-primary);
      display: flex;
      align-items: center;
      justify-content: center;
      cursor: pointer;
      transition: all 0.15s ease;
    }

    .side-btn:hover:not(:disabled) {
      background: var(--bg-hover);
      color: var(--accent);
    }

    .side-btn:disabled {
      opacity: 0.4;
      cursor: not-allowed;
    }

    .side-btn[data-tooltip]::after {
      content: attr(data-tooltip);
      position: absolute;
      left: 48px;
      background: #0f172a;
      color: #fff;
      font-size: 11.5px;
      font-weight: 500;
      padding: 5px 9px;
      border-radius: 6px;
      white-space: nowrap;
      opacity: 0;
      pointer-events: none;
      transform: translateX(-4px);
      transition: all 0.15s ease;
      box-shadow: var(--shadow-sm);
    }

    .side-btn:hover::after {
      opacity: 1;
      transform: translateX(0);
    }

    .divider-h {
      height: 1px;
      width: 100%;
      background: var(--border-color);
      margin: 2px 0;
    }

    /* ==========================================================================
       PANEL INSPEKTOR KANAN (KUSTOMISASI NODE TERPILIH)
       ========================================================================== */
    .inspector-panel {
      position: fixed;
      right: 12px;
      top: 74px;
      width: 270px;
      max-height: calc(100vh - 145px);
      overflow-y: auto;
      z-index: 45;
      padding: 14px;
      background: var(--bg-surface);
      backdrop-filter: blur(12px);
      -webkit-backdrop-filter: blur(12px);
      border: 1px solid var(--border-color);
      border-radius: var(--radius-lg);
      box-shadow: var(--shadow-md);
      display: flex;
      flex-direction: column;
      gap: 14px;
      transition: transform 0.2s ease, opacity 0.2s ease;
    }

    .inspector-panel.hidden {
      opacity: 0;
      pointer-events: none;
      transform: translateX(16px);
    }

    .inspector-header {
      display: flex;
      align-items: center;
      justify-content: space-between;
      border-bottom: 1px solid var(--border-color);
      padding-bottom: 8px;
    }

    .inspector-title {
      font-size: 13px;
      font-weight: 700;
      display: flex;
      align-items: center;
      gap: 6px;
    }

    .field-group {
      display: flex;
      flex-direction: column;
      gap: 6px;
    }

    .field-label {
      font-size: 11px;
      font-weight: 700;
      text-transform: uppercase;
      letter-spacing: 0.04em;
      color: var(--text-secondary);
    }

    .field-input, .field-textarea {
      width: 100%;
      padding: 8px 10px;
      font-size: 13px;
      font-family: inherit;
      color: var(--text-primary);
      background: var(--bg-surface-solid);
      border: 1px solid var(--border-color);
      border-radius: var(--radius-sm);
    }

    .field-textarea {
      resize: vertical;
      min-height: 66px;
    }

    .field-input:focus, .field-textarea:focus {
      outline: none;
      border-color: var(--accent);
    }

    .color-grid {
      display: grid;
      grid-template-columns: repeat(6, 1fr);
      gap: 7px;
    }

    .color-swatch {
      width: 100%;
      aspect-ratio: 1;
      border-radius: 8px;
      border: 2px solid transparent;
      cursor: pointer;
      transition: transform 0.12s ease;
    }

    .color-swatch:hover {
      transform: scale(1.12);
    }

    .color-swatch.active {
      border-color: var(--text-primary);
      box-shadow: 0 0 0 2px var(--bg-surface-solid) inset;
    }

    .shape-grid {
      display: grid;
      grid-template-columns: repeat(3, 1fr);
      gap: 6px;
    }

    .shape-btn {
      padding: 7px 4px;
      font-size: 11.5px;
      font-weight: 600;
      border-radius: 8px;
      border: 1px solid var(--border-color);
      background: var(--bg-surface-solid);
      color: var(--text-primary);
      cursor: pointer;
      text-align: center;
    }

    .shape-btn.active {
      background: var(--accent-soft);
      border-color: var(--accent);
      color: var(--accent);
    }

    .emoji-grid {
      display: grid;
      grid-template-columns: repeat(6, 1fr);
      gap: 4px;
    }

    .emoji-btn {
      padding: 5px;
      font-size: 16px;
      border-radius: 7px;
      border: 1px solid transparent;
      background: transparent;
      cursor: pointer;
      text-align: center;
    }

    .emoji-btn:hover {
      background: var(--bg-hover);
    }

    .emoji-btn.active {
      background: var(--accent-soft);
      border-color: var(--accent);
    }

    /* ==========================================================================
       KANVAS UTAMA PETA PIKIRAN (PAN & ZOOM LAYER)
       ========================================================================== */
    #viewport {
      position: relative;
      width: 100vw;
      height: 100vh;
      overflow: hidden;
      cursor: grab;
      background-image: radial-gradient(var(--dot-color) 1.35px, transparent 1.35px);
      background-size: 24px 24px;
    }

    #viewport.grabbing {
      cursor: grabbing;
    }

    #world {
      position: absolute;
      top: 0;
      left: 0;
      transform-origin: 0 0;
      will-change: transform;
    }

    #edges-svg {
      position: absolute;
      top: 0;
      left: 0;
      width: 1px;
      height: 1px;
      pointer-events: none;
      overflow: visible;
    }

    #nodes-layer {
      position: absolute;
      top: 0;
      left: 0;
    }

    /* ==========================================================================
       GAYA NODE PETA PIKIRAN
       ========================================================================== */
    .mind-node {
      position: absolute;
      transform: translate(-50%, -50%);
      min-width: 90px;
      width: max-content;
      padding: 10px 16px;
      background: var(--node-bg);
      border: 2px solid var(--node-border);
      border-radius: 12px;
      box-shadow: var(--shadow-sm);
      cursor: pointer;
      transition: box-shadow 0.15s ease, border-color 0.15s ease, transform 0.08s ease;
      display: flex;
      flex-direction: column;
      gap: 4px;
      z-index: 2;
    }

    .mind-node:hover {
      box-shadow: var(--shadow-md);
      z-index: 5;
    }

    .mind-node.selected {
      box-shadow: 0 0 0 3px var(--accent-soft), var(--shadow-md);
      z-index: 10;
    }

    .mind-node.search-match {
      box-shadow: 0 0 0 4px rgba(245, 158, 11, 0.55), var(--shadow-lg);
      z-index: 11;
    }

    .mind-node.is-root {
      padding: 14px 24px;
      border-width: 2.5px;
      box-shadow: var(--shadow-md);
    }

    .mind-node.shape-pill {
      border-radius: 999px;
      padding-left: 20px;
      padding-right: 20px;
    }

    .mind-node.shape-card {
      border-radius: 8px;
      border-left-width: 6px;
    }

    .node-main-row {
      display: flex;
      align-items: center;
      gap: 7px;
    }

    .node-icon {
      font-size: 17px;
      line-height: 1;
      flex-shrink: 0;
    }

    .mind-node.is-root .node-icon {
      font-size: 21px;
    }

    .node-text {
      font-size: 14px;
      font-weight: 600;
      line-height: 1.35;
      white-space: pre;
      outline: none;
    }

    .mind-node.is-root .node-text {
      font-size: 17px;
      font-weight: 800;
    }

    .node-note-badge {
      display: inline-flex;
      align-items: center;
      gap: 4px;
      font-size: 11px;
      opacity: 0.85;
      margin-top: 2px;
      line-height: 1.3;
      word-break: break-word;
    }

    /* Tombol Collapse / Expand Cabang */
    .collapse-btn {
      position: absolute;
      right: -11px;
      top: 50%;
      transform: translateY(-50%);
      width: 22px;
      height: 22px;
      border-radius: 50%;
      background: var(--bg-surface-solid);
      border: 1.5px solid var(--accent);
      color: var(--accent);
      font-size: 11px;
      font-weight: 800;
      display: flex;
      align-items: center;
      justify-content: center;
      cursor: pointer;
      box-shadow: var(--shadow-sm);
      z-index: 6;
      transition: all 0.15s ease;
    }

    .collapse-btn:hover {
      background: var(--accent);
      color: #ffffff;
      transform: translateY(-50%) scale(1.12);
    }

    /* ==========================================================================
       KONTROL BAWAH (ZOOM & BANTUAN SHORTCUT)
       ========================================================================== */
    .bottom-bar {
      position: fixed;
      bottom: 14px;
      left: 14px;
      right: 14px;
      z-index: 45;
      display: flex;
      align-items: center;
      justify-content: space-between;
      pointer-events: none;
      gap: 10px;
    }

    .shortcut-pill, .zoom-controls {
      pointer-events: auto;
      display: flex;
      align-items: center;
      gap: 8px;
      padding: 6px 12px;
      background: var(--bg-surface);
      backdrop-filter: blur(12px);
      -webkit-backdrop-filter: blur(12px);
      border: 1px solid var(--border-color);
      border-radius: var(--radius-lg);
      box-shadow: var(--shadow-md);
      font-size: 12px;
      color: var(--text-secondary);
    }

    .kbd {
      display: inline-block;
      padding: 1px 5px;
      font-size: 10.5px;
      font-weight: 700;
      font-family: ui-monospace, SFMono-Regular, Menlo, monospace;
      color: var(--text-primary);
      background: var(--bg-hover);
      border: 1px solid var(--border-color);
      border-radius: 4px;
    }

    .zoom-level-text {
      min-width: 44px;
      text-align: center;
      font-weight: 700;
      font-size: 12px;
      color: var(--text-primary);
    }

    /* ==========================================================================
       MODAL KONFIRMASI & NOTIFIKASI TOAST
       ========================================================================== */
    .modal-backdrop {
      position: fixed;
      inset: 0;
      background: rgba(15, 23, 42, 0.55);
      backdrop-filter: blur(4px);
      z-index: 100;
      display: none;
      align-items: center;
      justify-content: center;
      padding: 16px;
    }

    .modal-backdrop.open {
      display: flex;
    }

    .modal-card {
      width: 100%;
      max-width: 410px;
      background: var(--bg-surface-solid);
      border: 1px solid var(--border-color);
      border-radius: var(--radius-lg);
      padding: 20px;
      box-shadow: var(--shadow-lg);
      display: flex;
      flex-direction: column;
      gap: 14px;
    }

    .modal-title {
      font-size: 16px;
      font-weight: 700;
    }

    .modal-desc {
      font-size: 13.5px;
      color: var(--text-secondary);
      line-height: 1.5;
    }

    .modal-actions {
      display: flex;
      justify-content: flex-end;
      gap: 8px;
      margin-top: 4px;
    }

    .toast-container {
      position: fixed;
      bottom: 66px;
      left: 50%;
      transform: translateX(-50%);
      z-index: 120;
      display: flex;
      flex-direction: column;
      gap: 8px;
      pointer-events: none;
    }

    .toast {
      background: #0f172a;
      color: #ffffff;
      padding: 9px 16px;
      border-radius: 999px;
      font-size: 12.5px;
      font-weight: 600;
      box-shadow: var(--shadow-lg);
      animation: fadeUp 0.2s ease;
    }

    @keyframes fadeUp {
      from { opacity: 0; transform: translateY(8px); }
      to { opacity: 1; transform: translateY(0); }
    }

    /* ==========================================================================
       RESPONSIVE MOBILE / TABLET
       ========================================================================== */
    @media (max-width: 860px) {
      .shortcut-pill {
        display: none;
      }
      .btn-label {
        display: none;
      }
      .search-input {
        width: 110px;
      }
      .search-input:focus {
        width: 145px;
      }
      .inspector-panel {
        top: auto;
        bottom: 66px;
        right: 12px;
        left: 62px;
        width: auto;
        max-height: 44vh;
      }
    }
  </style>
</head>
<body>

  <!-- ========================================================================
       HEADER ATAS: JUDUL, STATUS CACHE, SEARCH, IMPORT/EXPORT JSON & PDF
       ======================================================================== -->
  <header class="topbar">
    <div class="brand-group">
      <div class="brand-logo" title="PetaPikiran Studio">
        <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round">
          <circle cx="12" cy="12" r="3"></circle>
          <circle cx="4" cy="6" r="2"></circle>
          <circle cx="20" cy="6" r="2"></circle>
          <circle cx="4" cy="18" r="2"></circle>
          <circle cx="20" cy="18" r="2"></circle>
          <path d="M9.5 10.5L5.8 7.4M14.5 10.5l3.7-3.1M9.5 13.5l-3.7 3.1M14.5 13.5l3.7 3.1"></path>
        </svg>
      </div>
      <div class="title-wrapper">
        <input type="text" id="project-title" class="project-title-input" value="Peta Pikiran Proyek" aria-label="Judul Peta Pikiran">
        <div class="save-status">
          <span class="status-dot" id="save-dot" style="background: var(--success);"></span>
          <span id="save-text">Tersimpan otomatis di cache browser</span>
        </div>
      </div>
    </div>

    <div class="toolbar-actions">
      <!-- Pencarian Node -->
      <div class="search-box">
        <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2">
          <circle cx="11" cy="11" r="8"></circle>
          <line x1="21" y1="21" x2="16.65" y2="16.65"></line>
        </svg>
        <input type="text" id="search-input" class="search-input" placeholder="Cari node...">
      </div>

      <div class="divider-v"></div>

      <!-- Undo & Redo -->
      <button class="btn btn-icon" id="btn-undo" title="Urungkan (Ctrl+Z)">
        <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2"><path d="M3 7v6h6"></path><path d="M21 17a9 9 0 0 0-9-9 9 9 0 0 0-6 2.3L3 13"></path></svg>
      </button>
      <button class="btn btn-icon" id="btn-redo" title="Ulangi (Ctrl+Y)" disabled="">
        <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2"><path d="M21 7v6h-6"></path><path d="M3 17a9 9 0 0 1 9-9 9 9 0 0 1 6 2.3l3 2.7"></path></svg>
      </button>

      <div class="divider-v"></div>

      <!-- Peta Baru -->
      <button class="btn" id="btn-new" title="Buat Peta Pikiran Baru">
        <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path><polyline points="14 2 14 8 20 8"></polyline><line x1="12" y1="18" x2="12" y2="12"></line><line x1="9" y1="15" x2="15" y2="15"></line></svg>
        <span class="btn-label">Baru</span>
      </button>

      <!-- Import JSON -->
      <button class="btn" id="btn-import-json" title="Muat file .json">
        <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2"><path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"></path><polyline points="17 8 12 3 7 8"></polyline><line x1="12" y1="3" x2="12" y2="15"></line></svg>
        <span class="btn-label">Import JSON</span>
      </button>
      <input type="file" id="file-import-input" accept=".json,application/json" style="display: none;">

      <!-- Export JSON -->
      <button class="btn" id="btn-export-json" title="Unduh sebagai file .json">
        <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2"><path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"></path><polyline points="7 10 12 15 17 10"></polyline><line x1="12" y1="15" x2="12" y2="3"></line></svg>
        <span class="btn-label">Export JSON</span>
      </button>

      <!-- Simpan ke PDF -->
      <button class="btn btn-primary" id="btn-export-pdf" title="Simpan langsung sebagai dokumen PDF">
        <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path><polyline points="14 2 14 8 20 8"></polyline><path d="M9 15h6"></path><path d="M9 11h6"></path></svg>
        <span class="btn-label">Simpan PDF</span>
      </button>

      <!-- Toggle Tema Gelap/Terang -->
      <button class="btn btn-icon" id="btn-theme" title="Ganti Tema Terang / Gelap">
        <svg id="icon-moon" width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2"><path d="M21 12.79A9 9 0 1 1 11.21 3 7 7 0 0 0 21 12.79z"></path></svg>
        <svg id="icon-sun" width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" style="display:none;"><circle cx="12" cy="12" r="5"></circle><line x1="12" y1="1" x2="12" y2="3"></line><line x1="12" y1="21" x2="12" y2="23"></line><line x1="4.22" y1="4.22" x2="5.64" y2="5.64"></line><line x1="18.36" y1="18.36" x2="19.78" y2="19.78"></line><line x1="1" y1="12" x2="3" y2="12"></line><line x1="21" y1="12" x2="23" y2="12"></line><line x1="4.22" y1="19.78" x2="5.64" y2="18.36"></line><line x1="18.36" y1="5.64" x2="19.78" y2="4.22"></line></svg>
      </button>
    </div>
  </header>

  <!-- ========================================================================
       TOOLBAR KIRI: TAMBAH CABANG, SIBLING, HAPUS, & AUTO-LAYOUT
       ======================================================================== -->
  <aside class="side-toolbar">
    <button class="side-btn" id="btn-add-child" data-tooltip="Tambah Cabang (Tab)">
      <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2"><rect x="3" y="3" width="7" height="7" rx="1"></rect><rect x="14" y="14" width="7" height="7" rx="1"></rect><path d="M10 6.5h4a2 2 0 0 1 2 2V14"></path></svg>
    </button>
    <button class="side-btn" id="btn-add-sibling" data-tooltip="Tambah Saudara / Sibling (Enter)">
      <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2"><rect x="4" y="4" width="16" height="6" rx="1.5"></rect><rect x="4" y="14" width="16" height="6" rx="1.5"></rect></svg>
    </button>
    <button class="side-btn" id="btn-edit-node" data-tooltip="Edit Teks Node (F2 / Klik 2x)">
      <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2"><path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"></path><path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"></path></svg>
    </button>
    <button class="side-btn" id="btn-delete-node" data-tooltip="Hapus Node (Del)" style="color: var(--danger);">
      <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2"><polyline points="3 6 5 6 21 6"></polyline><path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"></path></svg>
    </button>

    <div class="divider-h"></div>

    <!-- Auto-Layout Modes -->
    <button class="side-btn" id="btn-layout-radial" data-tooltip="Tata Letak Otomatis: Radial Dua Sisi">
      <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2"><circle cx="12" cy="12" r="3"></circle><path d="M3 12h6M15 12h6M5 6l4.5 4M14.5 14L19 18M5 18l4.5-4M14.5 10L19 6"></path></svg>
    </button>
    <button class="side-btn" id="btn-layout-horizontal" data-tooltip="Tata Letak Otomatis: Pohon Horizontal">
      <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2"><rect x="3" y="9" width="5" height="6" rx="1"></rect><rect x="16" y="4" width="5" height="5" rx="1"></rect><rect x="16" y="15" width="5" height="5" rx="1"></rect><path d="M8 12h4M12 6.5v11M12 6.5h4M12 17.5h4"></path></svg>
    </button>
    <button class="side-btn" id="btn-layout-vertical" data-tooltip="Tata Letak Otomatis: Pohon Vertikal">
      <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2"><rect x="9" y="3" width="6" height="5" rx="1"></rect><rect x="4" y="16" width="5" height="5" rx="1"></rect><rect x="15" y="16" width="5" height="5" rx="1"></rect><path d="M12 8v4M6.5 12h11M6.5 12v4M17.5 12v4"></path></svg>
    </button>
  </aside>

  <!-- ========================================================================
       PANEL INSPEKTOR KANAN: KUSTOMISASI WARNA, BENTUK, IKON & CATATAN NODE
       ======================================================================== -->
  <aside class="inspector-panel" id="inspector-panel">
    <div class="inspector-header">
      <span class="inspector-title">
        <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2"><circle cx="12" cy="12" r="3"></circle><path d="M19.4 15a1.65 1.65 0 0 0 .33 1.82l.06.06a2 2 0 0 1 0 2.83 2 2 0 0 1-2.83 0l-.06-.06a1.65 1.65 0 0 0-1.82-.33 1.65 1.65 0 0 0-1 1.51V21a2 2 0 0 1-2 2 2 2 0 0 1-2-2v-.09A1.65 1.65 0 0 0 9 19.4a1.65 1.65 0 0 0-1.82.33l-.06.06a2 2 0 0 1-2.83 0 2 2 0 0 1 0-2.83l.06-.06a1.65 1.65 0 0 0 .33-1.82 1.65 1.65 0 0 0-1.51-1H3a2 2 0 0 1-2-2 2 2 0 0 1 2-2h.09A1.65 1.65 0 0 0 4.6 9a1.65 1.65 0 0 0-.33-1.82l-.06-.06a2 2 0 0 1 0-2.83 2 2 0 0 1 2.83 0l.06.06a1.65 1.65 0 0 0 1.82.33H9a1.65 1.65 0 0 0 1-1.51V3a2 2 0 0 1 2-2 2 2 0 0 1 2 2v.09a1.65 1.65 0 0 0 1 1.51 1.65 1.65 0 0 0 1.82-.33l.06-.06a2 2 0 0 1 2.83 0 2 2 0 0 1 0 2.83l-.06.06a1.65 1.65 0 0 0-.33 1.82V9a1.65 1.65 0 0 0 1.51 1H21a2 2 0 0 1 2 2 2 2 0 0 1-2 2h-.09a1.65 1.65 0 0 0-1.51 1z"></path></svg>
        Properti Node
      </span>
      <button class="btn btn-icon" id="btn-close-inspector" style="padding:4px;" title="Tutup Panel">✕</button>
    </div>

    <div class="field-group">
      <label class="field-label" for="insp-text">Teks Utama (Enter untuk baris baru)</label>
      <textarea id="insp-text" class="field-textarea" rows="2" style="min-height: 44px; white-space: pre;" placeholder="Tulis topik node..."></textarea>
    </div>

    <div class="field-group">
      <label class="field-label">Warna Node</label>
      <div class="color-grid" id="insp-colors"><button type="button" class="color-swatch" data-color="indigo" style="background-color: rgb(79, 70, 229); border-color: rgb(55, 48, 163);" title="indigo"></button><button type="button" class="color-swatch" data-color="sky" style="background-color: rgb(2, 132, 199); border-color: rgb(3, 105, 161);" title="sky"></button><button type="button" class="color-swatch" data-color="emerald" style="background-color: rgb(5, 150, 105); border-color: rgb(4, 120, 87);" title="emerald"></button><button type="button" class="color-swatch" data-color="amber" style="background-color: rgb(217, 119, 6); border-color: rgb(180, 83, 9);" title="amber"></button><button type="button" class="color-swatch" data-color="rose" style="background-color: rgb(225, 29, 72); border-color: rgb(190, 18, 60);" title="rose"></button><button type="button" class="color-swatch" data-color="purple" style="background-color: rgb(124, 58, 237); border-color: rgb(109, 40, 217);" title="purple"></button><button type="button" class="color-swatch active" data-color="soft-indigo" style="background-color: rgb(238, 242, 255); border-color: rgb(129, 140, 248);" title="soft-indigo"></button><button type="button" class="color-swatch" data-color="soft-sky" style="background-color: rgb(224, 242, 254); border-color: rgb(56, 189, 248);" title="soft-sky"></button><button type="button" class="color-swatch" data-color="soft-emerald" style="background-color: rgb(209, 250, 229); border-color: rgb(52, 211, 153);" title="soft-emerald"></button><button type="button" class="color-swatch" data-color="soft-amber" style="background-color: rgb(254, 243, 199); border-color: rgb(251, 191, 36);" title="soft-amber"></button><button type="button" class="color-swatch" data-color="soft-rose" style="background-color: rgb(255, 228, 230); border-color: rgb(251, 113, 133);" title="soft-rose"></button><button type="button" class="color-swatch" data-color="neutral" style="background-color: rgb(255, 255, 255); border-color: rgb(203, 213, 225);" title="neutral"></button></div>
    </div>

    <div class="field-group">
      <label class="field-label">Bentuk Node</label>
      <div class="shape-grid" id="insp-shapes">
        <button type="button" class="shape-btn active" data-shape="rounded">Kotak</button>
        <button type="button" class="shape-btn" data-shape="pill">Kapsul</button>
        <button type="button" class="shape-btn" data-shape="card">Kartu</button>
      </div>
    </div>

    <div class="field-group">
      <label class="field-label">Ikon Cepat</label>
      <div class="emoji-grid" id="insp-emojis"><button type="button" class="emoji-btn active" data-emoji="" title="Tanpa ikon">🚫</button><button type="button" class="emoji-btn" data-emoji="💡" title="Gunakan ikon 💡">💡</button><button type="button" class="emoji-btn" data-emoji="🎯" title="Gunakan ikon 🎯">🎯</button><button type="button" class="emoji-btn" data-emoji="🚀" title="Gunakan ikon 🚀">🚀</button><button type="button" class="emoji-btn" data-emoji="📌" title="Gunakan ikon 📌">📌</button><button type="button" class="emoji-btn" data-emoji="✅" title="Gunakan ikon ✅">✅</button><button type="button" class="emoji-btn" data-emoji="⭐" title="Gunakan ikon ⭐">⭐</button><button type="button" class="emoji-btn" data-emoji="🔥" title="Gunakan ikon 🔥">🔥</button><button type="button" class="emoji-btn" data-emoji="📊" title="Gunakan ikon 📊">📊</button><button type="button" class="emoji-btn" data-emoji="🧠" title="Gunakan ikon 🧠">🧠</button><button type="button" class="emoji-btn" data-emoji="⚡" title="Gunakan ikon ⚡">⚡</button><button type="button" class="emoji-btn" data-emoji="📅" title="Gunakan ikon 📅">📅</button></div>
    </div>

    <div class="field-group">
      <label class="field-label" for="insp-note">Catatan / Deskripsi</label>
      <textarea id="insp-note" class="field-textarea" placeholder="Tambahkan detail atau catatan penting..."></textarea>
    </div>
  </aside>

  <!-- ========================================================================
       AREA KANVAS INTERAKTIF (VIEWPORT + WORLD + SVG EDGES + NODES)
       ======================================================================== -->
  <main id="viewport" style="background-size: 12.0404px 12.0404px; background-position: 315.717px 281.459px;" class="">
    <div id="world" style="transform: translate(315.717px, 281.459px) scale(0.501682);">
      <svg id="edges-svg"><path d="M 0 0 C -140 0, -140 -140, -280 -140" fill="none" stroke="#0ea5e9" stroke-width="2" stroke-linecap="round" opacity="0.8"></path><path d="M -280 -140 C -410 -140, -410 -200, -540 -200" fill="none" stroke="#0ea5e9" stroke-width="1.5" stroke-linecap="round" opacity="0.8"></path><path d="M -280 -140 C -410 -140, -410 -90, -540 -90" fill="none" stroke="#0ea5e9" stroke-width="1.5" stroke-linecap="round" opacity="0.8"></path><path d="M 0 0 C 120.5 0, 120.5 -169, 241 -169" fill="none" stroke="#10b981" stroke-width="2" stroke-linecap="round" opacity="0.8"></path><path d="M 241 -169 C 400.5 -169, 400.5 -190, 560 -190" fill="none" stroke="#10b981" stroke-width="1.5" stroke-linecap="round" opacity="0.8"></path><path d="M 241 -169 C 400.5 -169, 400.5 -75, 560 -75" fill="none" stroke="#10b981" stroke-width="1.5" stroke-linecap="round" opacity="0.8"></path><path d="M 0 0 C 128.5 0, 128.5 -55, 257 -55" fill="none" stroke="#f59e0b" stroke-width="2" stroke-linecap="round" opacity="0.8"></path><path d="M 257 -55 C 461.5 -55, 461.5 48, 666 48" fill="none" stroke="#f59e0b" stroke-width="1.5" stroke-linecap="round" opacity="0.8"></path><path d="M 0 0 C -140 0, -140 130, -280 130" fill="none" stroke="#f43f5e" stroke-width="2" stroke-linecap="round" opacity="0.8"></path><path d="M 241 -169 C 385.5 -169, 385.5 -2, 530 -2" fill="none" stroke="#10b981" stroke-width="1.5" stroke-linecap="round" opacity="0.8"></path><path d="M 0 0 C 142.5 0, 142.5 109, 285 109" fill="none" stroke="#6366f1" stroke-width="2" stroke-linecap="round" opacity="0.8"></path><path d="M 0 0 C 139.5 0, 139.5 212, 279 212" fill="none" stroke="#0ea5e9" stroke-width="2" stroke-linecap="round" opacity="0.8"></path><path d="M 285 109 C 384.5 109, 384.5 104, 484 104" fill="none" stroke="#6366f1" stroke-width="1.5" stroke-linecap="round" opacity="0.8"></path></svg>
      <div id="nodes-layer"><div class="mind-node is-root" data-id="root" style="background-color: rgb(79, 70, 229); border-color: rgb(55, 48, 163); color: rgb(255, 255, 255); left: 0px; top: 0px;"><div class="node-main-row"><span class="node-icon">🚀</span><div class="node-text">Peluncuran Aplikasi Barusda dsaf</div></div><div class="node-note-badge">📝 Target rilis kuartal ini dengan fokus pada penga…</div></div><div class="mind-node" data-id="n1" style="background-color: rgb(224, 242, 254); border-color: rgb(56, 189, 248); color: rgb(12, 74, 110); left: -280px; top: -140px;"><div class="node-main-row"><span class="node-icon">🧠</span><div class="node-text">Riset &amp; Strategi</div></div><div class="node-note-badge">📝 Wawancara 20 calon pengguna &amp; analisis kompetito…</div><button class="collapse-btn" type="button" title="Ciutkan cabang" style="right: auto; left: -11px;">−</button></div><div class="mind-node shape-card" data-id="n1_1" style="background-color: rgb(255, 255, 255); border-color: rgb(203, 213, 225); color: rgb(15, 23, 42); left: -540px; top: -200px;"><div class="node-main-row"><span class="node-icon">🎯</span><div class="node-text">Validasi Masalah Pasar</div></div></div><div class="mind-node shape-card" data-id="n1_2" style="background-color: rgb(255, 255, 255); border-color: rgb(203, 213, 225); color: rgb(15, 23, 42); left: -540px; top: -90px;"><div class="node-main-row"><span class="node-icon">✅</span><div class="node-text">Penentuan Fitur MVP</div></div></div><div class="mind-node" data-id="n2" style="background-color: rgb(209, 250, 229); border-color: rgb(52, 211, 153); color: rgb(6, 78, 59); left: 241px; top: -169px;"><div class="node-main-row"><span class="node-icon">⚡</span><div class="node-text">Desain &amp; Pengembangan</div></div><div class="node-note-badge">📝 Sprint mingguan setiap hari Senin.</div><button class="collapse-btn" type="button" title="Ciutkan cabang">−</button></div><div class="mind-node shape-pill" data-id="n2_1" style="background-color: rgb(255, 255, 255); border-color: rgb(203, 213, 225); color: rgb(15, 23, 42); left: 560px; top: -190px;"><div class="node-main-row"><span class="node-icon">💡</span><div class="node-text">Prototipe UI/UX Interaktif</div></div></div><div class="mind-node shape-pill" data-id="n2_2" style="background-color: rgb(255, 255, 255); border-color: rgb(203, 213, 225); color: rgb(15, 23, 42); left: 560px; top: -75px;"><div class="node-main-row"><span class="node-icon">🔥</span><div class="node-text">Pengujian Performa &amp; Keamanan</div></div></div><div class="mind-node" data-id="n3" style="background-color: rgb(254, 243, 199); border-color: rgb(251, 191, 36); color: rgb(120, 53, 15); left: 257px; top: -55px;"><div class="node-main-row"><span class="node-icon">📊</span><div class="node-text">Pemasaran &amp; Distribusi</div></div><div class="node-note-badge">📝 Kampanye pra-peluncuran 2 minggu sebelumnya.</div><button class="collapse-btn" type="button" title="Ciutkan cabang">−</button></div><div class="mind-node shape-card" data-id="n3_1" style="background-color: rgb(255, 255, 255); border-color: rgb(203, 213, 225); color: rgb(15, 23, 42); left: 666px; top: 48px;"><div class="node-main-row"><span class="node-icon">📌</span><div class="node-text">Landing Page &amp; Waitlist</div></div></div><div class="mind-node" data-id="n4" style="background-color: rgb(255, 228, 230); border-color: rgb(251, 113, 133); color: rgb(136, 19, 55); left: -280px; top: 130px;"><div class="node-main-row"><span class="node-icon">⭐</span><div class="node-text">Evaluasi &amp; Metrik KPI</div></div><div class="node-note-badge">📝 Pantau retensi hari ke-7 dan kepuasan pengguna.</div></div><div class="mind-node" data-id="node_mxa65sz5_xhv9" style="background-color: rgb(255, 255, 255); border-color: rgb(203, 213, 225); color: rgb(15, 23, 42); left: 530px; top: -2px;"><div class="node-main-row"><div class="node-text">Topik Baru</div></div></div><div class="mind-node selected" data-id="node_mxa65vx4_hhsn" style="background-color: rgb(238, 242, 255); border-color: rgb(129, 140, 248); color: rgb(30, 27, 75); left: 285px; top: 109px;"><div class="node-main-row"><div class="node-text" contenteditable="true">sdf sdfsd fsd fsd fdsf dsf dsf</div></div><button class="collapse-btn" type="button" title="Ciutkan cabang">−</button></div><div class="mind-node" data-id="node_mxa660tb_3c18" style="background-color: rgb(224, 242, 254); border-color: rgb(56, 189, 248); color: rgb(12, 74, 110); left: 279px; top: 212px;"><div class="node-main-row"><div class="node-text">Topik Baru</div></div></div><div class="mind-node" data-id="node_mxa6672u_texs" style="background-color: rgb(255, 255, 255); border-color: rgb(203, 213, 225); color: rgb(15, 23, 42); left: 484px; top: 104px;"><div class="node-main-row"><div class="node-text">Topik Baru</div></div></div></div>
    </div>
  </main>

  <!-- ========================================================================
       BAR BAWAH: PANDUAN SHORTCUT & KONTROL ZOOM / FIT TO SCREEN
       ======================================================================== -->
  <footer class="bottom-bar">
    <div class="shortcut-pill">
      <span><span class="kbd">Tab</span> Cabang</span>
      <span>•</span>
      <span><span class="kbd">Enter</span> Saudara</span>
      <span>•</span>
      <span><span class="kbd">F2</span> / Klik 2x Edit</span>
      <span>•</span>
      <span><span class="kbd">Del</span> Hapus</span>
      <span>•</span>
      <span>Geser kanvas kosong untuk Pan</span>
    </div>

    <div class="zoom-controls">
      <button class="btn btn-icon" id="btn-zoom-out" title="Perkecil (Zoom Out)">−</button>
      <span class="zoom-level-text" id="zoom-label">50%</span>
      <button class="btn btn-icon" id="btn-zoom-in" title="Perbesar (Zoom In)">+</button>
      <div class="divider-v"></div>
      <button class="btn" id="btn-fit-screen" title="Pusatkan seluruh peta pikiran ke layar" style="padding: 5px 9px; font-size: 12px;">
        Pusatkan
      </button>
    </div>
  </footer>

  <!-- ========================================================================
       MODAL KONFIRMASI PETA BARU
       ======================================================================== -->
  <div class="modal-backdrop" id="confirm-modal">
    <div class="modal-card">
      <div class="modal-title">Buat Peta Pikiran Baru?</div>
      <div class="modal-desc">
        Tindakan ini akan mengganti kanvas saat ini dengan peta pikiran kosong baru. Pastikan Anda sudah melakukan <strong>Export JSON</strong> atau <strong>Simpan PDF</strong> jika ingin menyimpan pekerjaan sebelumnya.
      </div>
      <div class="modal-actions">
        <button class="btn" id="modal-cancel">Batal</button>
        <button class="btn btn-primary" id="modal-confirm">Ya, Buat Baru</button>
      </div>
    </div>
  </div>

  <!-- Toast Notification Container -->
  <div class="toast-container" id="toast-container"></div>

  <script>
    /**
     * ==========================================================================
     * PETAPIKIRAN STUDIO — ENGINE UTAMA (100% MANDIRI)
     * ==========================================================================
     * Mencakup:
     * - Manajemen State Tree & Undo/Redo Stack
     * - Auto-save & Load dari localStorage (Cache Browser)
     * - Rendering Node DOM & Kurva Bezier SVG Real-time
     * - Pan, Zoom (Wheel + Pinch + Tombol), Fit-to-Screen, & Drag Node
     * - 3 Algoritma Auto-Layout (Radial Dua Sisi, Pohon Horizontal, Pohon Vertikal)
     * - Import & Export JSON
     * - Generator PDF Biner High-DPI Mandiri (Canvas 2D -> JPEG -> PDF 1.4 Binary)
     */

    (function () {
      'use strict';

      const STORAGE_KEY = 'petapikiran_studio_v1';
      const THEME_KEY = 'petapikiran_theme_v1';

      // Palet Warna Kurasi Modern (Background, Border, Teks)
      const COLOR_PALETTE = [
        { id: 'indigo', bg: '#4f46e5', border: '#3730a3', text: '#ffffff', edge: '#6366f1' },
        { id: 'sky',    bg: '#0284c7', border: '#0369a1', text: '#ffffff', edge: '#0ea5e9' },
        { id: 'emerald',bg: '#059669', border: '#047857', text: '#ffffff', edge: '#10b981' },
        { id: 'amber',  bg: '#d97706', border: '#b45309', text: '#ffffff', edge: '#f59e0b' },
        { id: 'rose',   bg: '#e11d48', border: '#be123c', text: '#ffffff', edge: '#f43f5e' },
        { id: 'purple', bg: '#7c3aed', border: '#6d28d9', text: '#ffffff', edge: '#8b5cf6' },
        { id: 'soft-indigo',  bg: '#eef2ff', border: '#818cf8', text: '#1e1b4b', edge: '#6366f1' },
        { id: 'soft-sky',     bg: '#e0f2fe', border: '#38bdf8', text: '#0c4a6e', edge: '#0ea5e9' },
        { id: 'soft-emerald', bg: '#d1fae5', border: '#34d399', text: '#064e3b', edge: '#10b981' },
        { id: 'soft-amber',   bg: '#fef3c7', border: '#fbbf24', text: '#78350f', edge: '#f59e0b' },
        { id: 'soft-rose',    bg: '#ffe4e6', border: '#fb7185', text: '#881337', edge: '#f43f5e' },
        { id: 'neutral',      bg: '#ffffff', border: '#cbd5e1', text: '#0f172a', edge: '#94a3b8' }
      ];

      const EMOJI_LIST = ['', '💡', '🎯', '🚀', '📌', '✅', '⭐', '🔥', '📊', '🧠', '⚡', '📅'];

      // Data Contoh Awal yang Informatif
      function createDefaultSampleData() {
        return {
          title: 'Rencana Peluncuran Produk Digital',
          nodes: {
            'root': {
              id: 'root',
              parentId: null,
              text: 'Peluncuran Aplikasi Baru',
              x: 0,
              y: 0,
              color: 'indigo',
              shape: 'rounded',
              icon: '🚀',
              note: 'Target rilis kuartal ini dengan fokus pada pengalaman pengguna.',
              collapsed: false
            },
            'n1': {
              id: 'n1',
              parentId: 'root',
              text: 'Riset & Strategi',
              x: -280,
              y: -140,
              color: 'soft-sky',
              shape: 'rounded',
              icon: '🧠',
              note: 'Wawancara 20 calon pengguna & analisis kompetitor.',
              collapsed: false
            },
            'n1_1': {
              id: 'n1_1',
              parentId: 'n1',
              text: 'Validasi Masalah Pasar',
              x: -540,
              y: -200,
              color: 'neutral',
              shape: 'card',
              icon: '🎯',
              note: '',
              collapsed: false
            },
            'n1_2': {
              id: 'n1_2',
              parentId: 'n1',
              text: 'Penentuan Fitur MVP',
              x: -540,
              y: -90,
              color: 'neutral',
              shape: 'card',
              icon: '✅',
              note: '',
              collapsed: false
            },
            'n2': {
              id: 'n2',
              parentId: 'root',
              text: 'Desain & Pengembangan',
              x: 290,
              y: -130,
              color: 'soft-emerald',
              shape: 'rounded',
              icon: '⚡',
              note: 'Sprint mingguan setiap hari Senin.',
              collapsed: false
            },
            'n2_1': {
              id: 'n2_1',
              parentId: 'n2',
              text: 'Prototipe UI/UX Interaktif',
              x: 560,
              y: -190,
              color: 'neutral',
              shape: 'pill',
              icon: '💡',
              note: '',
              collapsed: false
            },
            'n2_2': {
              id: 'n2_2',
              parentId: 'n2',
              text: 'Pengujian Performa & Keamanan',
              x: 560,
              y: -75,
              color: 'neutral',
              shape: 'pill',
              icon: '🔥',
              note: '',
              collapsed: false
            },
            'n3': {
              id: 'n3',
              parentId: 'root',
              text: 'Pemasaran & Distribusi',
              x: 280,
              y: 140,
              color: 'soft-amber',
              shape: 'rounded',
              icon: '📊',
              note: 'Kampanye pra-peluncuran 2 minggu sebelumnya.',
              collapsed: false
            },
            'n3_1': {
              id: 'n3_1',
              parentId: 'n3',
              text: 'Landing Page & Waitlist',
              x: 550,
              y: 140,
              color: 'neutral',
              shape: 'card',
              icon: '📌',
              note: '',
              collapsed: false
            },
            'n4': {
              id: 'n4',
              parentId: 'root',
              text: 'Evaluasi & Metrik KPI',
              x: -280,
              y: 130,
              color: 'soft-rose',
              shape: 'rounded',
              icon: '⭐',
              note: 'Pantau retensi hari ke-7 dan kepuasan pengguna.',
              collapsed: false
            }
          }
        };
      }

      // State Aplikasi
      let state = {
        title: 'Peta Pikiran Baru',
        nodes: {},
        selectedId: 'root',
        editingId: null,
        searchQuery: '',
        view: {
          x: window.innerWidth / 2,
          y: window.innerHeight / 2,
          scale: 1
        }
      };

      // Riwayat Undo & Redo
      let undoStack = [];
      let redoStack = [];
      const MAX_HISTORY = 40;

      // Referensi Elemen DOM
      const viewportEl = document.getElementById('viewport');
      const worldEl = document.getElementById('world');
      const edgesSvgEl = document.getElementById('edges-svg');
      const nodesLayerEl = document.getElementById('nodes-layer');
      const titleInputEl = document.getElementById('project-title');
      const saveTextEl = document.getElementById('save-text');
      const saveDotEl = document.getElementById('save-dot');
      const zoomLabelEl = document.getElementById('zoom-label');
      const searchInputEl = document.getElementById('search-input');

      // Inspektor Elemen
      const inspectorPanel = document.getElementById('inspector-panel');
      const inspText = document.getElementById('insp-text');
      const inspColors = document.getElementById('insp-colors');
      const inspShapes = document.getElementById('insp-shapes');
      const inspEmojis = document.getElementById('insp-emojis');
      const inspNote = document.getElementById('insp-note');

      // ========================================================================
      // INISIALISASI & PENYIMPANAN LOCALSTORAGE
      // ========================================================================
      function init() {
        initTheme();
        buildInspectorControls();

        const loaded = loadFromStorage();
        if (!loaded) {
          const sample = createDefaultSampleData();
          state.title = sample.title;
          state.nodes = sample.nodes;
          state.selectedId = 'root';
          saveToStorage(false);
        }

        titleInputEl.value = state.title;
        renderAll();
        setTimeout(() => fitToScreen(false), 60);
        bindEvents();
      }

      function initTheme() {
        const savedTheme = localStorage.getItem(THEME_KEY);
        if (savedTheme === 'dark') {
          document.body.classList.add('dark-mode');
          document.getElementById('icon-moon').style.display = 'none';
          document.getElementById('icon-sun').style.display = 'block';
        }
      }

      function toggleTheme() {
        const isDark = document.body.classList.toggle('dark-mode');
        localStorage.setItem(THEME_KEY, isDark ? 'dark' : 'light');
        document.getElementById('icon-moon').style.display = isDark ? 'none' : 'block';
        document.getElementById('icon-sun').style.display = isDark ? 'block' : 'none';
        renderAll();
      }

      function saveToStorage(showIndicator = true) {
        try {
          const payload = {
            version: 1,
            updatedAt: new Date().toISOString(),
            title: state.title,
            nodes: state.nodes
          };
          localStorage.setItem(STORAGE_KEY, JSON.stringify(payload));
          if (showIndicator) {
            saveDotEl.style.background = 'var(--success)';
            saveTextEl.textContent = 'Tersimpan otomatis di cache browser';
          }
        } catch (err) {
          console.error('Gagal menyimpan ke localStorage:', err);
          saveDotEl.style.background = 'var(--danger)';
          saveTextEl.textContent = 'Peringatan: Cache browser penuh';
        }
      }

      function loadFromStorage() {
        try {
          const raw = localStorage.getItem(STORAGE_KEY);
          if (!raw) return false;
          const parsed = JSON.parse(raw);
          if (parsed && parsed.nodes && parsed.nodes.root) {
            state.title = parsed.title || 'Peta Pikiran';
            state.nodes = parsed.nodes;
            state.selectedId = 'root';
            return true;
          }
        } catch (err) {
          console.error('Gagal memuat data dari cache:', err);
        }
        return false;
      }

      function pushHistory() {
        const snapshot = JSON.stringify({
          title: state.title,
          nodes: state.nodes,
          selectedId: state.selectedId
        });
        if (undoStack.length > 0 && undoStack[undoStack.length - 1] === snapshot) return;
        undoStack.push(snapshot);
        if (undoStack.length > MAX_HISTORY) undoStack.shift();
        redoStack = [];
        updateHistoryButtons();
      }

      function undo() {
        if (undoStack.length === 0) return;
        const currentSnapshot = JSON.stringify({
          title: state.title,
          nodes: state.nodes,
          selectedId: state.selectedId
        });
        redoStack.push(currentSnapshot);
        const prev = JSON.parse(undoStack.pop());
        state.title = prev.title;
        state.nodes = prev.nodes;
        state.selectedId = prev.selectedId;
        titleInputEl.value = state.title;
        updateHistoryButtons();
        saveToStorage();
        renderAll();
        showToast('Perubahan dibatalkan (Undo)');
      }

      function redo() {
        if (redoStack.length === 0) return;
        const currentSnapshot = JSON.stringify({
          title: state.title,
          nodes: state.nodes,
          selectedId: state.selectedId
        });
        undoStack.push(currentSnapshot);
        const next = JSON.parse(redoStack.pop());
        state.title = next.title;
        state.nodes = next.nodes;
        state.selectedId = next.selectedId;
        titleInputEl.value = state.title;
        updateHistoryButtons();
        saveToStorage();
        renderAll();
        showToast('Perubahan diulangi (Redo)');
      }

      function updateHistoryButtons() {
        document.getElementById('btn-undo').disabled = undoStack.length === 0;
        document.getElementById('btn-redo').disabled = redoStack.length === 0;
      }

      // ========================================================================
      // UTILITAS TREE / STRUKTUR NODE
      // ========================================================================
      function generateId() {
        return 'node_' + Date.now().toString(36) + '_' + Math.random().toString(36).slice(2, 6);
      }

      function getChildren(parentId) {
        return Object.values(state.nodes).filter(n => n.parentId === parentId);
      }

      function isNodeVisible(nodeId) {
        let curr = state.nodes[nodeId];
        while (curr && curr.parentId) {
          const parent = state.nodes[curr.parentId];
          if (!parent) break;
          if (parent.collapsed) return false;
          curr = parent;
        }
        return true;
      }

      function getColorObj(colorId) {
        return COLOR_PALETTE.find(c => c.id === colorId) || COLOR_PALETTE[COLOR_PALETTE.length - 1];
      }

      function addChildNode(parentId) {
        const parent = state.nodes[parentId] || state.nodes['root'];
        if (!parent) return;

        pushHistory();
        if (parent.collapsed) parent.collapsed = false;

        const siblings = getChildren(parent.id);
        const id = generateId();

        // Tentukan posisi awal yang cerdas di sekitar induk
        let offsetX = 240;
        let offsetY = (siblings.length - 0.5) * 85;

        if (parent.id === 'root') {
          const side = siblings.length % 2 === 0 ? 1 : -1;
          offsetX = side * 260;
          offsetY = (Math.floor(siblings.length / 2) - 0.5) * 110;
        } else if (parent.x < 0) {
          offsetX = -240;
        }

        // Pilih warna aksen otomatis untuk cabang tingkat 1
        const defaultColors = ['soft-sky', 'soft-emerald', 'soft-amber', 'soft-rose', 'soft-indigo'];
        const chosenColor = parent.id === 'root'
          ? defaultColors[siblings.length % defaultColors.length]
          : 'neutral';

        state.nodes[id] = {
          id,
          parentId: parent.id,
          text: 'Topik Baru',
          x: Math.round(parent.x + offsetX),
          y: Math.round(parent.y + offsetY),
          color: chosenColor,
          shape: 'rounded',
          icon: '',
          note: '',
          collapsed: false
        };

        state.selectedId = id;
        saveToStorage();
        renderAll();
        startInlineEdit(id);
      }

      function addSiblingNode(nodeId) {
        const node = state.nodes[nodeId];
        if (!node || !node.parentId) {
          // Jika root terpilih, tambahkan cabang
          addChildNode('root');
          return;
        }
        addChildNode(node.parentId);
      }

      function deleteNode(nodeId) {
        if (!nodeId || nodeId === 'root') {
          showToast('Node utama (Root) tidak dapat dihapus');
          return;
        }
        const target = state.nodes[nodeId];
        if (!target) return;

        pushHistory();
        const parentId = target.parentId;

        // Kumpulkan semua keturunan secara rekursif
        const toDelete = new Set([nodeId]);
        let added = true;
        while (added) {
          added = false;
          for (const n of Object.values(state.nodes)) {
            if (n.parentId && toDelete.has(n.parentId) && !toDelete.has(n.id)) {
              toDelete.add(n.id);
              added = true;
            }
          }
        }

        toDelete.forEach(id => delete state.nodes[id]);
        state.selectedId = parentId && state.nodes[parentId] ? parentId : 'root';
        saveToStorage();
        renderAll();
        showToast('Node beserta cabangnya dihapus');
      }

      function toggleCollapse(nodeId) {
        const node = state.nodes[nodeId];
        if (!node) return;
        pushHistory();
        node.collapsed = !node.collapsed;
        saveToStorage();
        renderAll();
      }

      // ========================================================================
      // ALGORITMA AUTO-LAYOUT (RADIAL DUA SISI, HORIZONTAL, VERTIKAL)
      // ========================================================================
      function applyAutoLayout(mode) {
        const root = state.nodes['root'];
        if (!root) return;

        pushHistory();
        root.x = 0;
        root.y = 0;

        if (mode === 'radial') {
          const topChildren = getChildren('root');
          const rightGroup = [];
          const leftGroup = [];
          topChildren.forEach((child, idx) => {
            if (idx % 2 === 0) rightGroup.push(child);
            else leftGroup.push(child);
          });

          layoutHorizontalSubtree(rightGroup, 1, 270, 92);
          layoutHorizontalSubtree(leftGroup, -1, 270, 92);
          showToast('Tata letak Radial Dua Sisi diterapkan');
        } else if (mode === 'horizontal') {
          const topChildren = getChildren('root');
          layoutHorizontalSubtree(topChildren, 1, 270, 90);
          showToast('Tata letak Pohon Horizontal diterapkan');
        } else if (mode === 'vertical') {
          const topChildren = getChildren('root');
          layoutVerticalSubtree(topChildren, 220, 145);
          showToast('Tata letak Pohon Vertikal diterapkan');
        }

        saveToStorage();
        renderAll();
        fitToScreen(true);
      }

      function countVisibleLeaves(nodeId) {
        const node = state.nodes[nodeId];
        if (!node || node.collapsed) return 1;
        const children = getChildren(nodeId);
        if (children.length === 0) return 1;
        return children.reduce((sum, c) => sum + countVisibleLeaves(c.id), 0);
      }

      function layoutHorizontalSubtree(nodesList, dir, levelGap, leafGap) {
        const totalLeaves = nodesList.reduce((sum, n) => sum + countVisibleLeaves(n.id), 0);
        let currentY = -((totalLeaves - 1) * leafGap) / 2;

        function place(node, depth) {
          const leaves = countVisibleLeaves(node.id);
          const blockHeight = (leaves - 1) * leafGap;
          node.x = dir * depth * levelGap;
          node.y = Math.round(currentY + blockHeight / 2);

          const children = node.collapsed ? [] : getChildren(node.id);
          if (children.length === 0) {
            currentY += leafGap;
          } else {
            children.forEach(child => place(child, depth + 1));
          }
        }

        nodesList.forEach(n => place(n, 1));
      }

      function layoutVerticalSubtree(nodesList, leafWidth, levelHeight) {
        const totalLeaves = nodesList.reduce((sum, n) => sum + countVisibleLeaves(n.id), 0);
        let currentX = -((totalLeaves - 1) * leafWidth) / 2;

        function place(node, depth) {
          const leaves = countVisibleLeaves(node.id);
          const blockWidth = (leaves - 1) * leafWidth;
          node.x = Math.round(currentX + blockWidth / 2);
          node.y = depth * levelHeight;

          const children = node.collapsed ? [] : getChildren(node.id);
          if (children.length === 0) {
            currentX += leafWidth;
          } else {
            children.forEach(child => place(child, depth + 1));
          }
        }

        nodesList.forEach(n => place(n, 1));
      }

      // ========================================================================
      // RENDERING DOM NODE & GARIS KURVA BEZIER SVG
      // ========================================================================
      function renderAll() {
        updateTransform();
        renderNodes();
        renderEdges();
        syncInspector();
      }

      function updateTransform() {
        const { x, y, scale } = state.view;
        worldEl.style.transform = `translate(${x}px, ${y}px) scale(${scale})`;
        zoomLabelEl.textContent = `${Math.round(scale * 100)}%`;

        // Gerakkan pola grid titik mengikuti pan & zoom
        const gridSize = 24 * scale;
        viewportEl.style.backgroundSize = `${gridSize}px ${gridSize}px`;
        viewportEl.style.backgroundPosition = `${x}px ${y}px`;
      }

      function renderNodes() {
        nodesLayerEl.innerHTML = '';
        const query = state.searchQuery.trim().toLowerCase();
        const isDark = document.body.classList.contains('dark-mode');

        Object.values(state.nodes).forEach(node => {
          if (!isNodeVisible(node.id)) return;

          const el = document.createElement('div');
          el.className = 'mind-node';
          el.dataset.id = node.id;
          if (node.id === 'root') el.classList.add('is-root');
          if (node.id === state.selectedId) el.classList.add('selected');
          if (node.shape === 'pill') el.classList.add('shape-pill');
          if (node.shape === 'card') el.classList.add('shape-card');

          if (query && (node.text.toLowerCase().includes(query) || (node.note && node.note.toLowerCase().includes(query)))) {
            el.classList.add('search-match');
          }

          const colorObj = getColorObj(node.color);
          // Adaptasi tema gelap untuk node neutral
          if (node.color === 'neutral' && isDark) {
            el.style.backgroundColor = '#1e293b';
            el.style.borderColor = '#475569';
            el.style.color = '#f8fafc';
          } else {
            el.style.backgroundColor = colorObj.bg;
            el.style.borderColor = colorObj.border;
            el.style.color = colorObj.text;
          }

          el.style.left = `${node.x}px`;
          el.style.top = `${node.y}px`;

          // Baris utama (ikon + teks)
          const mainRow = document.createElement('div');
          mainRow.className = 'node-main-row';

          if (node.icon) {
            const iconSpan = document.createElement('span');
            iconSpan.className = 'node-icon';
            iconSpan.textContent = node.icon;
            mainRow.appendChild(iconSpan);
          }

          const textDiv = document.createElement('div');
          textDiv.className = 'node-text';
          textDiv.textContent = node.text;
          mainRow.appendChild(textDiv);
          el.appendChild(mainRow);

          // Catatan singkat jika ada
          if (node.note && node.note.trim() !== '') {
            const noteDiv = document.createElement('div');
            noteDiv.className = 'node-note-badge';
            noteDiv.textContent = '📝 ' + (node.note.length > 48 ? node.note.slice(0, 48) + '…' : node.note);
            el.appendChild(noteDiv);
          }

          // Tombol Collapse/Expand jika punya anak
          const children = getChildren(node.id);
          if (children.length > 0 && node.id !== 'root') {
            const colBtn = document.createElement('button');
            colBtn.className = 'collapse-btn';
            colBtn.type = 'button';
            colBtn.title = node.collapsed ? `Bentangkan ${children.length} cabang` : 'Ciutkan cabang';
            colBtn.textContent = node.collapsed ? `+${children.length}` : '−';
            if (node.x < 0) {
              colBtn.style.right = 'auto';
              colBtn.style.left = '-11px';
            }
            colBtn.addEventListener('pointerdown', e => e.stopPropagation());
            colBtn.addEventListener('click', e => {
              e.stopPropagation();
              toggleCollapse(node.id);
            });
            el.appendChild(colBtn);
          }

          // Event Drag & Seleksi Node
          attachNodePointerEvents(el, node);
          nodesLayerEl.appendChild(el);
        });
      }

      function renderEdges() {
        let pathsHtml = '';

        Object.values(state.nodes).forEach(node => {
          if (!node.parentId || !isNodeVisible(node.id)) return;
          const parent = state.nodes[node.parentId];
          if (!parent) return;

          const x1 = parent.x;
          const y1 = parent.y;
          const x2 = node.x;
          const y2 = node.y;
          const dx = x2 - x1;
          const dy = y2 - y1;

          // Kurva Bezier ramping langsung pada koordinat world
          const d = Math.abs(dx) >= Math.abs(dy) * 0.65
            ? `M ${x1} ${y1} C ${x1 + dx * 0.5} ${y1}, ${x2 - dx * 0.5} ${y2}, ${x2} ${y2}`
            : `M ${x1} ${y1} C ${x1} ${y1 + dy * 0.5}, ${x2} ${y2 - dy * 0.5}, ${x2} ${y2}`;

          const colorObj = getColorObj(node.color !== 'neutral' ? node.color : parent.color);
          const strokeWidth = parent.id === 'root' ? 2 : 1.5;

          pathsHtml += `<path d="${d}" fill="none" stroke="${colorObj.edge}" stroke-width="${strokeWidth}" stroke-linecap="round" opacity="0.8" />`;
        });

        edgesSvgEl.innerHTML = pathsHtml;
      }

      // ========================================================================
      // INTERAKSI DRAG NODE, EDIT INLINE, PAN & ZOOM KANVAS
      // ========================================================================
      function attachNodePointerEvents(el, node) {
        let isDragging = false;
        let startClientX = 0;
        let startClientY = 0;
        let origX = node.x;
        let origY = node.y;
        let moved = false;

        el.addEventListener('pointerdown', e => {
          if (state.editingId === node.id) return;
          if (e.button !== 0 && e.pointerType === 'mouse') return;
          e.stopPropagation();

          isDragging = true;
          moved = false;
          startClientX = e.clientX;
          startClientY = e.clientY;
          origX = node.x;
          origY = node.y;

          // Update seleksi node secara visual tanpa menghancurkan elemen DOM yang sedang diklik
          if (state.selectedId !== node.id) {
            state.selectedId = node.id;
            nodesLayerEl.querySelectorAll('.mind-node.selected').forEach(n => n.classList.remove('selected'));
            el.classList.add('selected');
            syncInspector();
          }

          try {
            if (el.isConnected && !el.hasPointerCapture(e.pointerId)) {
              el.setPointerCapture(e.pointerId);
            }
          } catch (_) {
            // Abaikan jika pointer sudah dilepas oleh browser
          }
        });

        el.addEventListener('pointermove', e => {
          if (!isDragging) return;
          const dx = (e.clientX - startClientX) / state.view.scale;
          const dy = (e.clientY - startClientY) / state.view.scale;

          if (!moved && (Math.abs(dx) > 3 || Math.abs(dy) > 3)) {
            moved = true;
            pushHistory();
          }

          if (moved) {
            node.x = Math.round(origX + dx);
            node.y = Math.round(origY + dy);
            el.style.left = `${node.x}px`;
            el.style.top = `${node.y}px`;
            renderEdges();
          }
        });

        const endDrag = e => {
          if (!isDragging) return;
          isDragging = false;
          try {
            if (el.isConnected && e.pointerId !== undefined && el.hasPointerCapture(e.pointerId)) {
              el.releasePointerCapture(e.pointerId);
            }
          } catch (_) {
            // Abaikan jika pointer capture sudah berakhir otomatis
          }
          if (moved) {
            saveToStorage();
            renderNodes();
          }
        };

        el.addEventListener('pointerup', endDrag);
        el.addEventListener('pointercancel', endDrag);

        el.addEventListener('dblclick', e => {
          e.stopPropagation();
          startInlineEdit(node.id);
        });
      }

      function startInlineEdit(nodeId) {
        const node = state.nodes[nodeId];
        if (!node) return;
        state.editingId = nodeId;
        state.selectedId = nodeId;

        const nodeEl = nodesLayerEl.querySelector(`.mind-node[data-id="${nodeId}"]`);
        if (!nodeEl) return;
        const textEl = nodeEl.querySelector('.node-text');
        if (!textEl) return;

        const prevText = node.text;
        textEl.contentEditable = 'true';
        textEl.focus();

        // Seleksi seluruh teks
        const range = document.createRange();
        range.selectNodeContents(textEl);
        const sel = window.getSelection();
        sel.removeAllRanges();
        sel.addRange(range);

        const finishEdit = (save) => {
          if (state.editingId !== nodeId) return;
          state.editingId = null;
          textEl.contentEditable = 'false';
          const newText = textEl.innerText.replace(/\n+$/, '');
          if (save && newText.trim() && newText !== prevText) {
            pushHistory();
            node.text = newText;
            saveToStorage();
          } else {
            textEl.textContent = prevText;
          }
          renderAll();
        };

        textEl.onkeydown = (e) => {
          e.stopPropagation();
          if (e.key === 'Enter' && !e.shiftKey) {
            e.preventDefault();
            finishEdit(true);
          } else if (e.key === 'Escape') {
            e.preventDefault();
            finishEdit(false);
          }
        };

        textEl.onblur = () => finishEdit(true);
      }

      function setupViewportPanZoom() {
        let isPanning = false;
        let panStartX = 0;
        let panStartY = 0;
        let viewStartX = 0;
        let viewStartY = 0;

        viewportEl.addEventListener('pointerdown', e => {
          if (e.target !== viewportEl && e.target !== worldEl && e.target !== edgesSvgEl) return;
          if (state.editingId) return;

          isPanning = true;
          viewportEl.classList.add('grabbing');
          panStartX = e.clientX;
          panStartY = e.clientY;
          viewStartX = state.view.x;
          viewStartY = state.view.y;
          try {
            if (!viewportEl.hasPointerCapture(e.pointerId)) {
              viewportEl.setPointerCapture(e.pointerId);
            }
          } catch (_) {}
        });

        viewportEl.addEventListener('pointermove', e => {
          if (!isPanning) return;
          state.view.x = viewStartX + (e.clientX - panStartX);
          state.view.y = viewStartY + (e.clientY - panStartY);
          updateTransform();
        });

        const endPan = e => {
          if (!isPanning) return;
          isPanning = false;
          viewportEl.classList.remove('grabbing');
          try {
            if (e.pointerId !== undefined && viewportEl.hasPointerCapture(e.pointerId)) {
              viewportEl.releasePointerCapture(e.pointerId);
            }
          } catch (_) {}
        };

        viewportEl.addEventListener('pointerup', endPan);
        viewportEl.addEventListener('pointercancel', endPan);

        // Zoom dengan scroll mouse / trackpad
        viewportEl.addEventListener('wheel', e => {
          e.preventDefault();
          const zoomFactor = e.deltaY < 0 ? 1.1 : 0.9;
          zoomAtPoint(zoomFactor, e.clientX, e.clientY);
        }, { passive: false });
      }

      function zoomAtPoint(factor, clientX, clientY) {
        const oldScale = state.view.scale;
        const newScale = Math.min(2.6, Math.max(0.25, oldScale * factor));
        if (newScale === oldScale) return;

        const worldX = (clientX - state.view.x) / oldScale;
        const worldY = (clientY - state.view.y) / oldScale;

        state.view.scale = newScale;
        state.view.x = clientX - worldX * newScale;
        state.view.y = clientY - worldY * newScale;
        updateTransform();
      }

      function fitToScreen(animate = true) {
        const visibleNodes = Object.values(state.nodes).filter(n => isNodeVisible(n.id));
        if (visibleNodes.length === 0) return;

        let minX = Infinity, maxX = -Infinity, minY = Infinity, maxY = -Infinity;
        visibleNodes.forEach(n => {
          minX = Math.min(minX, n.x - 140);
          maxX = Math.max(maxX, n.x + 140);
          minY = Math.min(minY, n.y - 60);
          maxY = Math.max(maxY, n.y + 60);
        });

        const contentW = Math.max(300, maxX - minX);
        const contentH = Math.max(200, maxY - minY);
        const padX = window.innerWidth < 768 ? 70 : 220;
        const padY = 170;

        const availW = Math.max(200, window.innerWidth - padX);
        const availH = Math.max(200, window.innerHeight - padY);
        const targetScale = Math.min(1.15, Math.max(0.3, Math.min(availW / contentW, availH / contentH)));

        const centerX = (minX + maxX) / 2;
        const centerY = (minY + maxY) / 2;

        state.view.scale = targetScale;
        state.view.x = window.innerWidth / 2 - centerX * targetScale;
        state.view.y = window.innerHeight / 2 - centerY * targetScale + 10;

        if (animate) {
          worldEl.style.transition = 'transform 0.25s cubic-bezier(0.2, 0.8, 0.2, 1)';
          updateTransform();
          setTimeout(() => { worldEl.style.transition = ''; }, 260);
        } else {
          updateTransform();
        }
      }

      // ========================================================================
      // PANEL INSPEKTOR PROPERTI NODE
      // ========================================================================
      function buildInspectorControls() {
        // Render tombol warna
        COLOR_PALETTE.forEach(c => {
          const btn = document.createElement('button');
          btn.type = 'button';
          btn.className = 'color-swatch';
          btn.dataset.color = c.id;
          btn.style.backgroundColor = c.bg;
          btn.style.borderColor = c.border;
          btn.title = c.id;
          btn.addEventListener('click', () => {
            const node = state.nodes[state.selectedId];
            if (!node) return;
            pushHistory();
            node.color = c.id;
            saveToStorage();
            renderAll();
          });
          inspColors.appendChild(btn);
        });

        // Render tombol bentuk
        inspShapes.querySelectorAll('.shape-btn').forEach(btn => {
          btn.addEventListener('click', () => {
            const node = state.nodes[state.selectedId];
            if (!node) return;
            pushHistory();
            node.shape = btn.dataset.shape;
            saveToStorage();
            renderAll();
          });
        });

        // Render tombol emoji
        EMOJI_LIST.forEach(em => {
          const btn = document.createElement('button');
          btn.type = 'button';
          btn.className = 'emoji-btn';
          btn.dataset.emoji = em;
          btn.textContent = em || '🚫';
          btn.title = em ? `Gunakan ikon ${em}` : 'Tanpa ikon';
          btn.addEventListener('click', () => {
            const node = state.nodes[state.selectedId];
            if (!node) return;
            pushHistory();
            node.icon = em;
            saveToStorage();
            renderAll();
          });
          inspEmojis.appendChild(btn);
        });
      }

      function syncInspector() {
        const node = state.nodes[state.selectedId];
        if (!node) {
          inspectorPanel.classList.add('hidden');
          return;
        }
        inspectorPanel.classList.remove('hidden');

        if (document.activeElement !== inspText) {
          inspText.value = node.text;
        }
        if (document.activeElement !== inspNote) {
          inspNote.value = node.note || '';
        }

        inspColors.querySelectorAll('.color-swatch').forEach(btn => {
          btn.classList.toggle('active', btn.dataset.color === node.color);
        });

        inspShapes.querySelectorAll('.shape-btn').forEach(btn => {
          btn.classList.toggle('active', btn.dataset.shape === (node.shape || 'rounded'));
        });

        inspEmojis.querySelectorAll('.emoji-btn').forEach(btn => {
          btn.classList.toggle('active', btn.dataset.emoji === (node.icon || ''));
        });

        document.getElementById('btn-delete-node').disabled = node.id === 'root';
      }

      // ========================================================================
      // IMPORT & EXPORT JSON
      // ========================================================================
      function exportToJson() {
        const exportPayload = {
          app: 'PetaPikiran Studio',
          version: '1.0',
          exportedAt: new Date().toISOString(),
          title: state.title,
          nodes: state.nodes
        };

        const jsonStr = JSON.stringify(exportPayload, null, 2);
        const blob = new Blob([jsonStr], { type: 'application/json' });
        const url = URL.createObjectURL(blob);
        const safeName = (state.title || 'peta-pikiran').toLowerCase().replace(/[^a-z0-9-_]+/g, '-');

        const a = document.createElement('a');
        a.href = url;
        a.download = `${safeName}.json`;
        document.body.appendChild(a);
        a.click();
        document.body.removeChild(a);
        URL.revokeObjectURL(url);
        showToast('File JSON berhasil diunduh');
      }

      function importFromJsonFile(file) {
        if (!file) return;
        const reader = new FileReader();
        reader.onload = (e) => {
          try {
            const parsed = JSON.parse(e.target.result);
            if (!parsed || typeof parsed.nodes !== 'object' || !parsed.nodes.root) {
              throw new Error('Struktur JSON tidak valid atau tidak memiliki node root.');
            }
            pushHistory();
            state.title = parsed.title || file.name.replace(/\.json$/i, '') || 'Peta Pikiran Impor';
            state.nodes = parsed.nodes;
            state.selectedId = 'root';
            titleInputEl.value = state.title;
            saveToStorage();
            renderAll();
            fitToScreen(true);
            showToast('File JSON berhasil dimuat ke kanvas');
          } catch (err) {
            showToast('Gagal memuat JSON: Format file tidak valid');
            console.error(err);
          }
        };
        reader.readAsText(file);
      }

      // ========================================================================
      // EXPORT KE PDF BERESOLUSI TINGGI (GENERATOR PDF BINER MANDIRI)
      // ========================================================================
      function exportToPdf() {
        const visibleNodes = Object.values(state.nodes).filter(n => isNodeVisible(n.id));
        if (visibleNodes.length === 0) return;

        showToast('Membuat dokumen PDF beresolusi tinggi...');

        // 1. Hitung bounding box seluruh peta pikiran
        let minX = Infinity, maxX = -Infinity, minY = Infinity, maxY = -Infinity;
        visibleNodes.forEach(n => {
          const longestLine = (n.text || '').split('\n').reduce((m, l) => Math.max(m, l.length), 10);
          const halfW = Math.max(120, longestLine * 4.8 + 40);
          const lineCount = (n.text || '').split('\n').length;
          const halfH = lineCount * 14 + (n.note ? 34 : 20);
          minX = Math.min(minX, n.x - halfW);
          maxX = Math.max(maxX, n.x + halfW);
          minY = Math.min(minY, n.y - halfH);
          maxY = Math.max(maxY, n.y + halfH);
        });

        const margin = 80;
        const headerSpace = 65;
        const worldW = Math.max(800, (maxX - minX) + margin * 2);
        const worldH = Math.max(550, (maxY - minY) + margin * 2 + headerSpace);

        // Skala pixel tinggi (2x) agar teks tajam saat dicetak
        const dpr = 2;
        const canvas = document.createElement('canvas');
        canvas.width = Math.round(worldW * dpr);
        canvas.height = Math.round(worldH * dpr);
        const ctx = canvas.getContext('2d');
        ctx.scale(dpr, dpr);

        // Latar belakang putih bersih untuk cetak PDF
        ctx.fillStyle = '#ffffff';
        ctx.fillRect(0, 0, worldW, worldH);

        // Pola titik halus
        ctx.fillStyle = '#e2e8f0';
        for (let gx = 24; gx < worldW; gx += 28) {
          for (let gy = 24; gy < worldH; gy += 28) {
            ctx.beginPath();
            ctx.arc(gx, gy, 1.1, 0, Math.PI * 2);
            ctx.fill();
          }
        }

        // Judul Dokumen di Kiri Atas
        ctx.fillStyle = '#0f172a';
        ctx.font = 'bold 20px -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif';
        ctx.textAlign = 'left';
        ctx.textBaseline = 'top';
        ctx.fillText(state.title || 'Peta Pikiran', 36, 26);

        ctx.fillStyle = '#64748b';
        ctx.font = '12px -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif';
        ctx.fillText(`Diekspor dari PetaPikiran Studio • ${new Date().toLocaleDateString('id-ID')}`, 36, 52);

        const offsetX = -minX + margin;
        const offsetY = -minY + margin + headerSpace;

        // 2. Gambar Garis Kurva Bezier Penghubung
        visibleNodes.forEach(node => {
          if (!node.parentId) return;
          const parent = state.nodes[node.parentId];
          if (!parent) return;

          const x1 = parent.x + offsetX;
          const y1 = parent.y + offsetY;
          const x2 = node.x + offsetX;
          const y2 = node.y + offsetY;
          const dx = x2 - x1;
          const dy = y2 - y1;

          const colorObj = getColorObj(node.color !== 'neutral' ? node.color : parent.color);
          ctx.strokeStyle = colorObj.edge;
          ctx.lineWidth = parent.id === 'root' ? 2 : 1.5;
          ctx.lineCap = 'round';

          ctx.beginPath();
          ctx.moveTo(x1, y1);
          if (Math.abs(dx) >= Math.abs(dy) * 0.65) {
            ctx.bezierCurveTo(x1 + dx * 0.5, y1, x2 - dx * 0.5, y2, x2, y2);
          } else {
            ctx.bezierCurveTo(x1, y1 + dy * 0.5, x2, y2 - dy * 0.5, x2, y2);
          }
          ctx.stroke();
        });

        // 3. Gambar Setiap Node
        visibleNodes.forEach(node => {
          const cx = node.x + offsetX;
          const cy = node.y + offsetY;
          const isRoot = node.id === 'root';
          const colorObj = getColorObj(node.color);

          const fontSize = isRoot ? 16 : 13.5;
          ctx.font = `${isRoot ? '700' : '600'} ${fontSize}px -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif`;

          const label = (node.icon ? node.icon + ' ' : '') + node.text;
          const lines = label.split('\n');
          const lineHeight = fontSize * 1.35;
          const hasNote = node.note && node.note.trim() !== '';

          let maxLineW = 70;
          lines.forEach(l => {
            maxLineW = Math.max(maxLineW, ctx.measureText(l).width);
          });

          const padX = isRoot ? 24 : 18;
          const padY = isRoot ? 14 : 10;
          const boxW = maxLineW + padX * 2;
          const boxH = lines.length * lineHeight + padY * 2 + (hasNote ? 16 : 0);
          const rx = cx - boxW / 2;
          const ry = cy - boxH / 2;
          const radius = node.shape === 'pill' ? boxH / 2 : (node.shape === 'card' ? 8 : 12);

          // Bayangan halus node
          ctx.save();
          ctx.shadowColor = 'rgba(15, 23, 42, 0.10)';
          ctx.shadowBlur = 10;
          ctx.shadowOffsetY = 3;

          drawRoundedRect(ctx, rx, ry, boxW, boxH, radius);
          ctx.fillStyle = colorObj.bg;
          ctx.fill();
          ctx.restore();

          // Garis tepi node
          drawRoundedRect(ctx, rx, ry, boxW, boxH, radius);
          ctx.strokeStyle = colorObj.border;
          ctx.lineWidth = isRoot ? 2.5 : 1.8;
          ctx.stroke();

          // Aksen kiri khusus bentuk kartu
          if (node.shape === 'card') {
            ctx.fillStyle = colorObj.border;
            ctx.fillRect(rx, ry + 3, 5, boxH - 6);
          }

          // Teks Node
          ctx.fillStyle = colorObj.text;
          ctx.textAlign = 'center';
          ctx.textBaseline = 'middle';
          const textStartY = ry + padY + lineHeight / 2;
          lines.forEach((line, idx) => {
            ctx.fillText(line, cx, textStartY + idx * lineHeight);
          });

          if (hasNote) {
            ctx.font = '10.5px -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif';
            ctx.globalAlpha = 0.85;
            const shortNote = '📝 ' + (node.note.length > 36 ? node.note.slice(0, 36) + '…' : node.note);
            ctx.fillText(shortNote, cx, ry + boxH - padY - 4);
            ctx.globalAlpha = 1;
          }
        });

        // 4. Konversi Canvas menjadi File PDF Biner 1.4 Mandiri
        const jpegDataUrl = canvas.toDataURL('image/jpeg', 0.94);
        const pdfBlob = createPdfBlobFromJpeg(jpegDataUrl, canvas.width, canvas.height);

        const url = URL.createObjectURL(pdfBlob);
        const safeName = (state.title || 'peta-pikiran').toLowerCase().replace(/[^a-z0-9-_]+/g, '-');
        const a = document.createElement('a');
        a.href = url;
        a.download = `${safeName}.pdf`;
        document.body.appendChild(a);
        a.click();
        document.body.removeChild(a);
        URL.revokeObjectURL(url);

        showToast('File PDF berhasil diunduh!');
      }

      function wrapCanvasText(ctx, text, maxWidth) {
        const words = text.split(' ');
        const lines = [];
        let current = '';

        words.forEach(word => {
          const test = current ? current + ' ' + word : word;
          if (ctx.measureText(test).width > maxWidth && current) {
            lines.push(current);
            current = word;
          } else {
            current = test;
          }
        });
        if (current) lines.push(current);
        return lines.length ? lines : [''];
      }

      function drawRoundedRect(ctx, x, y, w, h, r) {
        const radius = Math.min(r, w / 2, h / 2);
        ctx.beginPath();
        ctx.moveTo(x + radius, y);
        ctx.arcTo(x + w, y, x + w, y + h, radius);
        ctx.arcTo(x + w, y + h, x, y + h, radius);
        ctx.arcTo(x, y + h, x, y, radius);
        ctx.arcTo(x, y, x + w, y, radius);
        ctx.closePath();
      }

      /**
       * Membangun struktur biner PDF 1.4 valid secara langsung dari stream JPEG
       * Tanpa dependensi library eksternal apa pun.
       */
      function createPdfBlobFromJpeg(jpegDataUrl, imgW, imgH) {
        const base64 = jpegDataUrl.split(',')[1];
        const rawBin = atob(base64);
        const imgBytes = new Uint8Array(rawBin.length);
        for (let i = 0; i < rawBin.length; i++) {
          imgBytes[i] = rawBin.charCodeAt(i);
        }

        // Ukuran halaman PDF dalam point (1 pt = 1/72 inch)
        const pageW = Math.round(imgW * 0.5);
        const pageH = Math.round(imgH * 0.5);

        const enc = new TextEncoder();
        const chunks = [];
        const offsets = [0];
        let byteLength = 0;

        function pushStr(str) {
          const bytes = enc.encode(str);
          chunks.push(bytes);
          byteLength += bytes.length;
        }

        function pushBytes(bytes) {
          chunks.push(bytes);
          byteLength += bytes.length;
        }

        pushStr('%PDF-1.4\n');

        // Obj 1: Catalog
        offsets.push(byteLength);
        pushStr('1 0 obj\n<< /Type /Catalog /Pages 2 0 R >>\nendobj\n');

        // Obj 2: Pages
        offsets.push(byteLength);
        pushStr('2 0 obj\n<< /Type /Pages /Kids [3 0 R] /Count 1 >>\nendobj\n');

        // Obj 3: Page
        offsets.push(byteLength);
        pushStr(`3 0 obj\n<< /Type /Page /Parent 2 0 R /MediaBox [0 0 ${pageW} ${pageH}] /Resources << /XObject << /Im0 4 0 R >> >> /Contents 5 0 R >>\nendobj\n`);

        // Obj 4: Image XObject (DCTDecode / JPEG)
        offsets.push(byteLength);
        pushStr(`4 0 obj\n<< /Type /XObject /Subtype /Image /Width ${imgW} /Height ${imgH} /ColorSpace /DeviceRGB /BitsPerComponent 8 /Filter /DCTDecode /Length ${imgBytes.length} >>\nstream\n`);
        pushBytes(imgBytes);
        pushStr('\nendstream\nendobj\n');

        // Obj 5: Content Stream menggambar Image memenuhi halaman
        const contentStream = `q ${pageW} 0 0 ${pageH} 0 0 cm /Im0 Do Q\n`;
        offsets.push(byteLength);
        pushStr(`5 0 obj\n<< /Length ${contentStream.length} >>\nstream\n${contentStream}endstream\nendobj\n`);

        // Cross-reference Table
        const xrefStart = byteLength;
        pushStr(`xref\n0 ${offsets.length}\n`);
        pushStr('0000000000 65535 f \n');
        for (let i = 1; i < offsets.length; i++) {
          pushStr(String(offsets[i]).padStart(10, '0') + ' 00000 n \n');
        }

        pushStr(`trailer\n<< /Size ${offsets.length} /Root 1 0 R >>\nstartxref\n${xrefStart}\n%%EOF`);

        return new Blob(chunks, { type: 'application/pdf' });
      }

      // ========================================================================
      // BINDING EVENT UI & SHORTCUT KEYBOARD
      // ========================================================================
      function bindEvents() {
        setupViewportPanZoom();

        // Judul proyek
        titleInputEl.addEventListener('change', () => {
          pushHistory();
          state.title = titleInputEl.value.trim() || 'Peta Pikiran';
          titleInputEl.value = state.title;
          saveToStorage();
        });

        // Pencarian real-time
        searchInputEl.addEventListener('input', () => {
          state.searchQuery = searchInputEl.value;
          renderNodes();
        });

        // Toolbar Atas
        document.getElementById('btn-undo').addEventListener('click', undo);
        document.getElementById('btn-redo').addEventListener('click', redo);
        document.getElementById('btn-theme').addEventListener('click', toggleTheme);
        document.getElementById('btn-export-json').addEventListener('click', exportToJson);
        document.getElementById('btn-export-pdf').addEventListener('click', exportToPdf);

        const fileInput = document.getElementById('file-import-input');
        document.getElementById('btn-import-json').addEventListener('click', () => fileInput.click());
        fileInput.addEventListener('change', e => {
          if (e.target.files && e.target.files[0]) {
            importFromJsonFile(e.target.files[0]);
            fileInput.value = '';
          }
        });

        // Modal Peta Baru
        const confirmModal = document.getElementById('confirm-modal');
        document.getElementById('btn-new').addEventListener('click', () => {
          confirmModal.classList.add('open');
        });
        document.getElementById('modal-cancel').addEventListener('click', () => {
          confirmModal.classList.remove('open');
        });
        document.getElementById('modal-confirm').addEventListener('click', () => {
          confirmModal.classList.remove('open');
          pushHistory();
          state.title = 'Peta Pikiran Baru';
          state.nodes = {
            root: {
              id: 'root',
              parentId: null,
              text: 'Ide Utama',
              x: 0,
              y: 0,
              color: 'indigo',
              shape: 'rounded',
              icon: '💡',
              note: '',
              collapsed: false
            }
          };
          state.selectedId = 'root';
          titleInputEl.value = state.title;
          saveToStorage();
          renderAll();
          fitToScreen(true);
          showToast('Peta pikiran baru dibuat');
        });

        // Toolbar Kiri
        document.getElementById('btn-add-child').addEventListener('click', () => addChildNode(state.selectedId));
        document.getElementById('btn-add-sibling').addEventListener('click', () => addSiblingNode(state.selectedId));
        document.getElementById('btn-edit-node').addEventListener('click', () => startInlineEdit(state.selectedId));
        document.getElementById('btn-delete-node').addEventListener('click', () => deleteNode(state.selectedId));

        document.getElementById('btn-layout-radial').addEventListener('click', () => applyAutoLayout('radial'));
        document.getElementById('btn-layout-horizontal').addEventListener('click', () => applyAutoLayout('horizontal'));
        document.getElementById('btn-layout-vertical').addEventListener('click', () => applyAutoLayout('vertical'));

        // Kontrol Zoom Bawah
        document.getElementById('btn-zoom-in').addEventListener('click', () => {
          zoomAtPoint(1.2, window.innerWidth / 2, window.innerHeight / 2);
        });
        document.getElementById('btn-zoom-out').addEventListener('click', () => {
          zoomAtPoint(0.82, window.innerWidth / 2, window.innerHeight / 2);
        });
        document.getElementById('btn-fit-screen').addEventListener('click', () => fitToScreen(true));

        // Inspektor Properti
        document.getElementById('btn-close-inspector').addEventListener('click', () => {
          inspectorPanel.classList.add('hidden');
        });

        inspText.addEventListener('input', () => {
          const node = state.nodes[state.selectedId];
          if (!node) return;
          node.text = inspText.value;
          saveToStorage();
          renderNodes();
          renderEdges();
        });

        inspNote.addEventListener('input', () => {
          const node = state.nodes[state.selectedId];
          if (!node) return;
          node.note = inspNote.value;
          saveToStorage();
          renderNodes();
        });

        // Shortcut Keyboard Global
        window.addEventListener('keydown', e => {
          const tag = document.activeElement ? document.activeElement.tagName : '';
          const isInputActive = tag === 'INPUT' || tag === 'TEXTAREA' || document.activeElement.isContentEditable;

          // Undo / Redo tetap aktif kecuali sedang mengetik di input teks
          if ((e.ctrlKey || e.metaKey) && e.key.toLowerCase() === 'z' && !isInputActive) {
            e.preventDefault();
            if (e.shiftKey) redo();
            else undo();
            return;
          }
          if ((e.ctrlKey || e.metaKey) && e.key.toLowerCase() === 'y' && !isInputActive) {
            e.preventDefault();
            redo();
            return;
          }

          if (isInputActive) return;

          if (e.key === 'Tab') {
            e.preventDefault();
            addChildNode(state.selectedId);
          } else if (e.key === 'Enter') {
            e.preventDefault();
            addSiblingNode(state.selectedId);
          } else if (e.key === 'F2') {
            e.preventDefault();
            startInlineEdit(state.selectedId);
          } else if (e.key === 'Delete' || e.key === 'Backspace') {
            e.preventDefault();
            deleteNode(state.selectedId);
          }
        });
      }

      function showToast(message) {
        const container = document.getElementById('toast-container');
        const el = document.createElement('div');
        el.className = 'toast';
        el.textContent = message;
        container.appendChild(el);
        setTimeout(() => {
          el.style.opacity = '0';
          el.style.transition = 'opacity 0.2s ease';
          setTimeout(() => el.remove(), 220);
        }, 2300);
      }

      // Jalankan Aplikasi saat DOM Siap
      window.addEventListener('DOMContentLoaded', init);
    })();
  </script>

</body></html>
