From: "Gruvery.Systems" <dg@gruvery.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions.keyboard-layout-osd: 3 -> 5
Date: Sun, 22 Nov 2026 21:18:50 +0000
Message-ID: <591858.patch.cd3c5f0ddac4@nixpkgs.nixlore.dev>
In-Reply-To: <591858@nixpkgs.nixlore.dev>
References: <591858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591858/commits/cd3c5f0ddac4e0a2d80599b34d30bbe7d0efbb87
X-GitHub-Login: gruvery-systems
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/desktops/gnome/extensions/extensions.json | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json
index fb7587fc6ac7..f5a375e08947 100644
--- a/pkgs/desktops/gnome/extensions/extensions.json
+++ b/pkgs/desktops/gnome/extensions/extensions.json
@@ -5851,7 +5851,8 @@
     "51": {"version": "2", "sha256": "1j1vv041l0n18m42addkqwpa9ihn4p9pca5hzydxw28d6azd4pb5", "metadata": "ewogICJfZ2VuZXJhdGVkIjogIkdlbmVyYXRlZCBieSBTd2VldFRvb3RoLCBkbyBub3QgZWRpdCIsCiAgImRlc2NyaXB0aW9uIjogIlVwIHRvIGZvdXIgaW5kZXBlbmRlbnQgZGVza3RvcCBjbG9jayBncm91cHMsIHdpdGggdGVuIHdvcmxkIGNsb2NrcyBwZXIgZ3JvdXAuIEN1c3RvbWl6ZSBlYWNoIGdyb3VwXHUyMDE5cyBjb3JuZXIsIG1vbml0b3IsIGZvbnRzLCBjb2xvcnMsIG9wYWNpdHksIGxheW91dCwgYW5kIGJhY2tncm91bmQuIFVzZXMgdGhlIHN5c3RlbSBjbG9jayBhbmQgaXRzIGV4aXN0aW5nIHRpbWUgc3luY2hyb25pemF0aW9uIHNlcnZpY2UuIiwKICAiZ2V0dGV4dC1kb21haW4iOiAiZGVza3RvcC13b3JsZC1jbG9ja3MiLAogICJuYW1lIjogIkRlc2t0b3AgV29ybGQgQ2xvY2tzIiwKICAic2V0dGluZ3Mtc2NoZW1hIjogIm9yZy5nbm9tZS5zaGVsbC5leHRlbnNpb25zLmRlc2t0b3Atd29ybGQtY2xvY2tzIiwKICAic2hlbGwtdmVyc2lvbiI6IFsKICAgICI0OSIsCiAgICAiNTAiLAogICAgIjUxIgogIF0sCiAgInVybCI6ICJodHRwczovL2dpdGh1Yi5jb20vaW5mYW1vdXMtcGF0dGVybi9nbm9tZS1kZXNrdG9wLXdvcmxkLWNsb2NrcyIsCiAgInV1aWQiOiAiZGVza3RvcC13b3JsZC1jbG9ja3NAaW5mYW1vdXMtcGF0dGVybi5naXRodWIuaW8iLAogICJ2ZXJzaW9uIjogMgp9"}
   }}
 , {"uuid": "keyboard-layout-osd@gruvery.systems", "name": "Keyboard Layout OSD", "pname": "keyboard-layout-osd", "description": "Shows a brief on-screen display when you switch keyboard layouts or input languages.", "link": "https://extensions.gnome.org/extension/10919/keyboard-layout-osd/", "shell_version_map": {
-    "50": {"version": "3", "sha256": "1r5fmq8ipmfkgmsidwsbm9bgdi6n5pfi7h9x6kmr7bzzf7lzc8gr", "metadata": "ewogICJfZ2VuZXJhdGVkIjogIkdlbmVyYXRlZCBieSBTd2VldFRvb3RoLCBkbyBub3QgZWRpdCIsCiAgImRlc2NyaXB0aW9uIjogIlNob3dzIGEgYnJpZWYgb24tc2NyZWVuIGRpc3BsYXkgd2hlbiB5b3Ugc3dpdGNoIGtleWJvYXJkIGxheW91dHMgb3IgaW5wdXQgbGFuZ3VhZ2VzLiIsCiAgIm5hbWUiOiAiS2V5Ym9hcmQgTGF5b3V0IE9TRCIsCiAgInNldHRpbmdzLXNjaGVtYSI6ICJvcmcuZ25vbWUuc2hlbGwuZXh0ZW5zaW9ucy5sYXlvdXQtb3NkIiwKICAic2hlbGwtdmVyc2lvbiI6IFsKICAgICI1MCIKICBdLAogICJ1cmwiOiAiaHR0cHM6Ly9naXRodWIuY29tL2dydXZlcnkva2V5Ym9hcmQtbGF5b3V0LW9zZCIsCiAgInV1aWQiOiAia2V5Ym9hcmQtbGF5b3V0LW9zZEBncnV2ZXJ5LnN5c3RlbXMiLAogICJ2ZXJzaW9uIjogMwp9"}
+    "50": {"version": "5", "sha256": "08lw4bkyxr52kgmmg636lmiqilhbdv3pjbnbl7wws6mdvkm0zrc0", "metadata": "ewogICJfZ2VuZXJhdGVkIjogIkdlbmVyYXRlZCBieSBTd2VldFRvb3RoLCBkbyBub3QgZWRpdCIsCiAgImRlc2NyaXB0aW9uIjogIlNob3dzIGEgYnJpZWYgb24tc2NyZWVuIGRpc3BsYXkgd2hlbiB5b3Ugc3dpdGNoIGtleWJvYXJkIGxheW91dHMgb3IgaW5wdXQgbGFuZ3VhZ2VzLiIsCiAgIm5hbWUiOiAiS2V5Ym9hcmQgTGF5b3V0IE9TRCIsCiAgInNldHRpbmdzLXNjaGVtYSI6ICJvcmcuZ25vbWUuc2hlbGwuZXh0ZW5zaW9ucy5sYXlvdXQtb3NkIiwKICAic2hlbGwtdmVyc2lvbiI6IFsKICAgICI1MCIsCiAgICAiNTEiCiAgXSwKICAidXJsIjogImh0dHBzOi8vZ2l0aHViLmNvbS9ncnV2ZXJ5LXN5c3RlbXMva2V5Ym9hcmQtbGF5b3V0LW9zZCIsCiAgInV1aWQiOiAia2V5Ym9hcmQtbGF5b3V0LW9zZEBncnV2ZXJ5LnN5c3RlbXMiLAogICJ2ZXJzaW9uIjogNQp9"},
+    "51": {"version": "5", "sha256": "08lw4bkyxr52kgmmg636lmiqilhbdv3pjbnbl7wws6mdvkm0zrc0", "metadata": "ewogICJfZ2VuZXJhdGVkIjogIkdlbmVyYXRlZCBieSBTd2VldFRvb3RoLCBkbyBub3QgZWRpdCIsCiAgImRlc2NyaXB0aW9uIjogIlNob3dzIGEgYnJpZWYgb24tc2NyZWVuIGRpc3BsYXkgd2hlbiB5b3Ugc3dpdGNoIGtleWJvYXJkIGxheW91dHMgb3IgaW5wdXQgbGFuZ3VhZ2VzLiIsCiAgIm5hbWUiOiAiS2V5Ym9hcmQgTGF5b3V0IE9TRCIsCiAgInNldHRpbmdzLXNjaGVtYSI6ICJvcmcuZ25vbWUuc2hlbGwuZXh0ZW5zaW9ucy5sYXlvdXQtb3NkIiwKICAic2hlbGwtdmVyc2lvbiI6IFsKICAgICI1MCIsCiAgICAiNTEiCiAgXSwKICAidXJsIjogImh0dHBzOi8vZ2l0aHViLmNvbS9ncnV2ZXJ5LXN5c3RlbXMva2V5Ym9hcmQtbGF5b3V0LW9zZCIsCiAgInV1aWQiOiAia2V5Ym9hcmQtbGF5b3V0LW9zZEBncnV2ZXJ5LnN5c3RlbXMiLAogICJ2ZXJzaW9uIjogNQp9"}
   }}
 , {"uuid": "DesaturatedTrayIconsGnome@davidthamm.github.com", "name": "Desaturated Tray Icons 2", "pname": "desaturated-tray-icons-2", "description": "Display all tray icons in grayscale", "link": "https://extensions.gnome.org/extension/10929/desaturated-tray-icons-2/", "shell_version_map": {
     "50": {"version": "1", "sha256": "14irrlj6a573ij02nij5ryy7hl3mrckxrpw8rw453x1idzh0agmc", "metadata": "ewogICJfZ2VuZXJhdGVkIjogIkdlbmVyYXRlZCBieSBTd2VldFRvb3RoLCBkbyBub3QgZWRpdCIsCiAgImRlc2NyaXB0aW9uIjogIkRpc3BsYXkgYWxsIHRyYXkgaWNvbnMgaW4gZ3JheXNjYWxlIiwKICAibmFtZSI6ICJEZXNhdHVyYXRlZCBUcmF5IEljb25zIDIiLAogICJzaGVsbC12ZXJzaW9uIjogWwogICAgIjUwIgogIF0sCiAgInVybCI6ICJodHRwczovL2dpdGh1Yi5jb20vZGF2aWR0aGFtbS9EZXNhdHVyYXRlZFRyYXlJY29uc0dub21lIiwKICAidXVpZCI6ICJEZXNhdHVyYXRlZFRyYXlJY29uc0dub21lQGRhdmlkdGhhbW0uZ2l0aHViLmNvbSIsCiAgInZlcnNpb24iOiAxCn0="}
