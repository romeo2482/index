# Remove the old "Download our App (Android)" banner from the homepage

## Context
The homepage of trimshoppingapp.com still shows the **old** banner (api.qrserver.com QR + link to
`/downloads/trim-supermarket.apk`) above the new TRIM Shop App banner (plugin 1.1.0, live and working).
The user tried to remove it in WP Admin but it's still there, and my Chrome automation is unreliable,
so I can't hunt for it in WP Admin. Assumption: "remobanner" = remove the **old** APK banner and keep the new one.

What we know from the live HTML: the old block is printed right after `<body>` (a `wp_body_open`-style hook),
only on the homepage, as one self-contained element:
`<div style="background:linear-gradient(90deg,#00A651,#007A3D);…"> <img src="https://api.qrserver.com/…trim-supermarket.apk…"> … <a href="…/downloads/trim-supermarket.apk">Download our App</a></div>`.
Its source is most likely a Code Snippets snippet (the site has Code Snippets), possibly the Ecomus theme.

## Approach: plugin 1.2.0 removes it and shows where it comes from
Add `wordpress-plugin/trim-shop-app/includes/class-trim-app-legacy-banner.php` (registered in `trim-shop-app.php`, like `Trim_App_Banner`):

1. **Remove it from the page (works no matter where it comes from).**
   On front-end requests (`template_redirect`, early), start an output buffer; in the callback find
   `trim-supermarket.apk`, walk back to the enclosing `<div style="background:linear-gradient(90deg,#00A651`
   and remove that element up to its matching `</div>` (balanced `<div`/`</div>` count, not a greedy regex).
   Only touches HTML responses; never touches the new `.trim-app-banner`, `/app/`, admin, REST or AJAX.
   Controlled by option `trim_app_hide_old_banner` (default **on**) — checkbox in WP Admin → TRIM App → Settings
   (same form/handler as the existing `home_banner` toggle in `class-trim-app-admin.php`).
2. **Tell the admin where it lives** (so it can be removed at the source too). On the TRIM App admin page add an
   "Old app banner" card that searches, read-only:
   - Code Snippets table (`{$wpdb->prefix}snippets`, if it exists): snippets whose `code` contains `trim-supermarket.apk` → name, id, active, "Edit snippet" link (`admin.php?page=edit-snippet&id=N`).
     If Code Snippets' own `Code_Snippets\deactivate_snippet()` exists, offer a **Deactivate** button (nonce + `manage_woocommerce`), otherwise just the link.
   - Active theme / child theme files and `wp_options` (LIKE `%trim-supermarket.apk%`, option names only) → list where found.
3. Bump plugin to **1.2.0** (header, `TRIM_APP_VERSION`, `readme.txt`), `uninstall.php` deletes the new option.
4. Rebuild: `npm run build:plugin` in `trim-shop` → copy to `wordpress-plugin/trim-shop-app-1.2.0.zip`.
   No app code changes (app build stays `72dc5b5ba6a0`-equivalent; only the plugin PHP changes).

The new banner (`class-trim-app-banner.php`), the APK file on the server and everything else stay untouched.

## Verification
- **Local WordPress (Playground, `trim-wp` launch config + `wordpress-plugin/dev/blueprint.json`)**: add a temporary mu-plugin in the dev scratch dir that echoes the exact old banner HTML on `wp_body_open` and inserts a fake `wp_snippets` row containing it. Then:
  - homepage HTML: old banner count 0, new `.trim-app-banner` 1, rest of page intact;
  - toggle off → old banner back; toggle on → gone;
  - admin page lists the fake snippet with an Edit link; `/app/`, `/wp-json/`, admin-ajax unaffected.
- **Live, after the user uploads 1.2.0** (Plugins → Upload → Replace current with uploaded): from here with curl —
  plugin version check, homepage: `trim-supermarket.apk` count 0, `api.qrserver.com` count 0, `trim-app-banner` 1;
  remind to purge LiteSpeed Cache if the old HTML is still cached.
- Then report what the "Old app banner" card says about the source, so the user can also delete the snippet.

Out of scope here (still pending, separate): Age Gate 17→18 and moving the 4 Laziza drinks — those need saving in WP Admin.
