# MBOX Email Archive Viewer v1.4.2

Offline desktop viewer for Gmail Takeout MBOX archives. Requires Windows and Python 3.10+.

## Install

1. Extract this folder.
2. Open PowerShell in this folder.
3. Run `python -m pip install -r requirements.txt`.
4. Double-click `run_viewer.bat`. If a `.venv` folder exists alongside the script, the launcher automatically uses it; otherwise it uses the Python launcher.

If you already installed dependencies in `.venv` for v1.0, copy that `.venv` folder into the extracted v1.3 project directory, or recreate it there and install requirements.

## Splitter workspace (v1.3.2)

- Drag the three splitter handles to resize the four panels independently.
- Float opens a separate window; Dock or closing that window returns it to its designated position. Hide removes a panel until reopened via View.
- View > Dock All Panels shows and reattaches all panels. Reset Layout also restores default sizes.
- Splitter dimensions and visibility are saved; floating panels reopen docked. Old native dock settings are ignored. Other preferences and Trash are preserved.
- Arbitrary drag-and-drop docking is not supported. The console is a read-only activity log.
- Upgrade in place: close the application, back up the old script and settings JSON, replace the supplied files, and retain the existing .venv. No new dependencies.
- Python syntax and baseline method comparison verified; integrated Windows GUI requires local testing.

## Features

- Open multiple `.mbox` archives; browse their messages in the left-hand list and preview messages on the right.
- Search sender, recipient, subject and date in the **currently selected archive** (not full body search).
- Preview plain text and sanitized HTML (remote images and active HTML are not loaded).
- Save individual attachments; export a selected message to EML (including attachments), TXT, or printable PDF (text content).
- Print the selected email; move messages to an application-managed Trash; restore from Trash.
- Export a **new** cleaned MBOX without trashed messages. The source MBOX is never modified.

## Important notes

- Trash and workspace preferences are tracked in `~/MBOX Email Archive Viewer/.mbox_email_archive_viewer.json` and is associated with an archive's absolute path, size, and modification timestamp. If you move or modify the MBOX file, Trash state will not automatically carry over.
- The viewer loads message headers in a background thread, so initial indexing of a very large archive can take time. It holds message metadata in memory, not all message bodies.
- Exported PDF and TXT files include text, not embedded attachments. Use EML to preserve original MIME content and attachments.
- Gmail labels are not automatically reconstructed into folders; open exported MBOX files individually.
- Search currently covers message headers, not message body.
- This is a local archive viewer, not a Gmail client. It does not sync with or delete messages from Gmail.
- For irreplaceable email, keep a separate backup of original MBOX files.

## Security

HTML is sanitized to remove scripts, images, styles, and active links before display. As with any email archive, avoid opening unknown attachments without scanning them.

## v1.3 update

Default date order is newest first (invalid dates last; missing timezone assumed UTC). Click column headers to reverse order or use Sort options for two fields. Column widths and sorting are saved. HTML View uses Qt WebEngine; Plain Text and View Source are available with zoom controls. Source view is a serialized MIME message, not a byte-exact dump. External resources and JavaScript are blocked; supported CID images are embedded. Very large HTML messages may exceed Qt's setHtml size limit; switch to Plain Text if needed. Printing and PDF export use the selected view. Windows GUI and rendering require local testing.

Install requirements using the Python interpreter in your existing virtual environment. Do not move a virtual environment; reuse its original path or recreate it. Back up the v1.3 script before replacing it. Existing Trash and non-layout settings are retained.

## Version 1.3

- Live zoom percentage; click to reset. Fit Width and Fit Page use Chromium document dimensions (minimum 25% zoom; very long messages may still scroll).
- Load Images permits remote HTTP(S) image requests for the current message or a saved sender address. Embedded CID images remain offline. Sender addresses are not authenticated; remote images may track you. Scripts, navigation and other network resource types remain blocked. Use Settings > Manage Trusted Senders to revoke permission. PDF/print jobs retain offline image policy.
- View > Auto-fit Columns toggles proportional widths; turn it off for persistent manual widths. Column widths respond to horizontal panel resizing, not vertical height alone.
- Reduced dock minimum sizes. Use View > Reset Layout if an old layout is restrictive.
- Update in place while preserving your existing .venv; no new dependencies.

## v1.4

- File > Import Emails / MBOX Archives...: select EML/MBOX/MBX files and create or select a managed archive. Preview counts before committing. Duplicate Message-IDs are skipped; messages without IDs use a header and decoded payload fingerprint. Deduplication is within the destination and current batch, including trashed messages.
- Managed archives live in `%USERPROFILE%\MBOX Email Archive Viewer\Managed Archives` and open automatically on startup unless explicitly closed. Back up this directory and the settings JSON. Imports stage a replacement of the managed destination only; original sources are not modified. Large imports may temporarily block the UI and require additional disk space.
- Settings > Open Settings File Location opens the application data folder containing `.mbox_email_archive_viewer.json`.
- Archive tree displays active and Trash counts. Ctrl/Shift select multiple rows for Trash or Restore; right-click provides these actions.
- Export MBOX (Exclude Trash) creates a new archive after confirmation; existing files cannot be overwritten.
- No new dependencies. Windows GUI testing pending.

## v1.4.1

Right-click an archive or its All Emails / Trash child to import directly into that managed archive, export that archive excluding Trash, open its containing folder, or Close Archive. Import is disabled for read-only archives. Closing does not delete or modify the MBOX or discard Trash records. Closed managed archives stay closed after restart; use File > Open MBOX(s) to reopen one. Importing new messages into a closed managed archive through the main menu also reopens it. Other read-only archives continue to be opened manually. The context menu targets the clicked archive, even if another archive is selected. No new dependencies.

## v1.4.2

- File > Open Managed Archive... lists managed archives not currently open. Check one or more, or use Select All / Deselect All, then Open Selected. Cancel makes no changes. Successfully reopened archives are no longer marked closed.
- Right-click empty space in Archives for Open MBOX(s), Open Managed Archive, and Import Emails / MBOX Archives.
- Managed archives open at startup unless explicitly closed. Closing an archive does not delete its file or Trash records.
- Settings now live at `%USERPROFILE%\MBOX Email Archive Viewer\.mbox_email_archive_viewer.json`. On first launch, if the new file is absent, the old home-folder JSON is validated and copied atomically; the original remains as a backup. An existing new settings file takes precedence. Migration failure stops startup without overwriting the legacy file. Back up the entire application data folder.
- No new dependencies. Workspace and email processing unchanged.
