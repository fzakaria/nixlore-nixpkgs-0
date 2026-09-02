From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sourcegit: 2026.18 -> 2026.21
Date: Wed, 02 Sep 2026 10:18:23 +0000
Message-ID: <559081.patch.9f99545c4efb@nixpkgs.nixlore.dev>
In-Reply-To: <559081@nixpkgs.nixlore.dev>
References: <559081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559081/commits/9f99545c4efb6aa7ad73904af4e44c937278cf10
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sourcegit/deps.json   | 52 +++++++++++++--------------
 pkgs/by-name/so/sourcegit/package.nix |  4 +--
 2 files changed, 28 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/so/sourcegit/deps.json b/pkgs/by-name/so/sourcegit/deps.json
index 13659339b418..c41a7dcc155a 100644
--- a/pkgs/by-name/so/sourcegit/deps.json
+++ b/pkgs/by-name/so/sourcegit/deps.json
@@ -6,8 +6,8 @@
   },
   {
     "pname": "Avalonia",
-    "version": "11.3.20",
-    "hash": "sha256-wxZMHdd1586ITBN8mGmG6vicsjPbkj5MQ8WPr9bKXTg="
+    "version": "11.3.22",
+    "hash": "sha256-bV80CsjuLWwWygp1wzNgvtA8K4GQQgNEXtoMSpbsjSc="
   },
   {
     "pname": "Avalonia.Angle.Windows.Natives",
@@ -21,8 +21,8 @@
   },
   {
     "pname": "Avalonia.Controls.ColorPicker",
-    "version": "11.3.20",
-    "hash": "sha256-hK1rHUO+n5v5GsHC91LTBAiWJ/oFuYdP1XGskEF6w8E="
+    "version": "11.3.22",
+    "hash": "sha256-YNd6nxOCo+DkKXiZ179lyj3+UaxegsGljEOqmTjImHw="
   },
   {
     "pname": "Avalonia.Controls.DataGrid",
@@ -31,28 +31,28 @@
   },
   {
     "pname": "Avalonia.Desktop",
-    "version": "11.3.20",
-    "hash": "sha256-fa3Zo1m701V/eSkk3d4mXZZCl0bNrMuQwvfGKiW1ORo="
+    "version": "11.3.22",
+    "hash": "sha256-exGUplIWkvYlQHInN1H+zbA0iqDL5klSJ2+2AtsOXV4="
   },
   {
     "pname": "Avalonia.Diagnostics",
-    "version": "11.3.20",
-    "hash": "sha256-xl2HEVrDAhGmVeM05b1ysH33z8QqNHdtRkRE3ZPDbkk="
+    "version": "11.3.22",
+    "hash": "sha256-ItdTNiAbNHihGwbs3Njba3U9dcqoXrxMiZjyvURLMWI="
   },
   {
     "pname": "Avalonia.Fonts.Inter",
-    "version": "11.3.20",
-    "hash": "sha256-qqaBAMV8kMPETXyAQpWLFgdZ1IwxtTziBPEvwsxY77M="
+    "version": "11.3.22",
+    "hash": "sha256-vF8ooh0KJDUH/u9Ap2kxGoy0byiNvS2FOxsz37O1Sf0="
   },
   {
     "pname": "Avalonia.FreeDesktop",
-    "version": "11.3.20",
-    "hash": "sha256-oMsRvp4l3zZmKad4MfVMw8Tf7vxFjcqzxNzEFvY4KV0="
+    "version": "11.3.22",
+    "hash": "sha256-GVTGsjJxJZysevISUqey0L4mA6junygbYf0ikPWDoSU="
   },
   {
     "pname": "Avalonia.Native",
-    "version": "11.3.20",
-    "hash": "sha256-9PLpnqtPWf/6NrFqNW2YuWpHshPkvd7P2aSJpGQaVaE="
+    "version": "11.3.22",
+    "hash": "sha256-srhFjYlg7inKXfLjOsFzpbO3pJyesou7eFaJn0uZxYQ="
   },
   {
     "pname": "Avalonia.Remote.Protocol",
@@ -61,33 +61,33 @@
   },
   {
     "pname": "Avalonia.Remote.Protocol",
-    "version": "11.3.20",
-    "hash": "sha256-ciwSNEcZIB7IiaqlPv9owqLNz6o0sHds4ef+vi43gQ0="
+    "version": "11.3.22",
+    "hash": "sha256-UZHrMfKqWvisq3TzmoiC6Ly80m/uBSwFqZrpJzjULzw="
   },
   {
     "pname": "Avalonia.Skia",
-    "version": "11.3.20",
-    "hash": "sha256-7O7RJVAh1peN0OgVu1Wxltd5O1oIffXBdf1IiL2RS5w="
+    "version": "11.3.22",
+    "hash": "sha256-xQcmzS7XSQiSvIwwyg8Q9gLTLyduO2kwZYs89Mrq9t4="
   },
   {
     "pname": "Avalonia.Themes.Fluent",
-    "version": "11.3.20",
-    "hash": "sha256-/QAl06y7XMtIdjdBueVMjCVZ1O7ILQKannfe7NKA9Co="
+    "version": "11.3.22",
+    "hash": "sha256-bOYYnO8sFSoyqKFIrX8kAXUoyPHCvcK7CekM5wXFHWQ="
   },
   {
     "pname": "Avalonia.Themes.Simple",
-    "version": "11.3.20",
-    "hash": "sha256-+8SgEA1kO/zpcy6yyhY8Tbd2Gtk6qaQ7ftjVdOC8scc="
+    "version": "11.3.22",
+    "hash": "sha256-zlNolCy8YBIQSiJD1DWX39aSwHutqa7taDUURC/UDG0="
   },
   {
     "pname": "Avalonia.Win32",
-    "version": "11.3.20",
-    "hash": "sha256-B1tIGSLnvKLTIvrAyONSMkxx5spduTIz2R0JpqVxRKo="
+    "version": "11.3.22",
+    "hash": "sha256-y29Pb/nAlh+IW+4AI1xnMrlJrj2Qe57cNZQYoaCLLT0="
   },
   {
     "pname": "Avalonia.X11",
-    "version": "11.3.20",
-    "hash": "sha256-Rq3Xm9wMH1XdVTz7K1z6XWFg/8DuyrLDiepRhNVH7lE="
+    "version": "11.3.22",
+    "hash": "sha256-OURvkW5iYuTJpaQPGzJX+Mkj7e+s6fq5MEcJZTJGrjc="
   },
   {
     "pname": "Azure.AI.OpenAI",
diff --git a/pkgs/by-name/so/sourcegit/package.nix b/pkgs/by-name/so/sourcegit/package.nix
index 3b3aaf6da5f2..daa8a181f04e 100644
--- a/pkgs/by-name/so/sourcegit/package.nix
+++ b/pkgs/by-name/so/sourcegit/package.nix
@@ -22,13 +22,13 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "sourcegit";
-  version = "2026.18";
+  version = "2026.21";
 
   src = fetchFromGitHub {
     owner = "sourcegit-scm";
     repo = "sourcegit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eDquAmIE9cbEpGhXBPWeuldyQ1/UltA0Np8XTQ0Qcdc=";
+    hash = "sha256-QKelsfqnmK3q0wnXgkB4UtK9eWRlbE3xJiGf+pwW6bw=";
     fetchSubmodules = true;
   };
 
