From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] v2rayn: 7.25.2 -> 7.25.4
Date: Sat, 03 Oct 2026 21:39:02 +0000
Message-ID: <569971.patch.8c3b11e9cc7d@nixpkgs.nixlore.dev>
In-Reply-To: <569971@nixpkgs.nixlore.dev>
References: <569971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569971/commits/8c3b11e9cc7da5bfa82a49998f672d04fda00544
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/v2/v2rayn/deps.json   | 44 +++++++++++++++---------------
 pkgs/by-name/v2/v2rayn/package.nix |  4 +--
 2 files changed, 24 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/v2/v2rayn/deps.json b/pkgs/by-name/v2/v2rayn/deps.json
index a58e5f453f73..8ef97e1e7423 100644
--- a/pkgs/by-name/v2/v2rayn/deps.json
+++ b/pkgs/by-name/v2/v2rayn/deps.json
@@ -111,8 +111,8 @@
   },
   {
     "pname": "Downloader",
-    "version": "5.9.6",
-    "hash": "sha256-K5d537COUFYZw6ArkXpr0i/ptOtyqUbtOBfO0pud95A="
+    "version": "5.9.8",
+    "hash": "sha256-AhKvplFqNDOtpUcnZWzxGIIGhexBgY+GWZtXbifHqus="
   },
   {
     "pname": "HarfBuzzSharp",
@@ -161,8 +161,8 @@
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
-    "version": "10.0.8",
-    "hash": "sha256-HV30fu+lF/GYkeVP+Yq/EU1FzgdMqwqlepCpvxUgugE="
+    "version": "10.0.12",
+    "hash": "sha256-RmT6sKxLVriTUzP1nunngByKuW3nxXyztuuBkqWmHFU="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
@@ -171,8 +171,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Logging.Abstractions",
-    "version": "10.0.8",
-    "hash": "sha256-VruWNhGycjxU2+BxiE++Aw2Tzv50lARcslDp66ImCDE="
+    "version": "10.0.12",
+    "hash": "sha256-NOqqYK+2HtPYbi4maergxpDQ4jfopwZrpb20WjhnCec="
   },
   {
     "pname": "Microsoft.Extensions.Logging.Abstractions",
@@ -201,8 +201,8 @@
   },
   {
     "pname": "ReactiveUI",
-    "version": "24.2.0",
-    "hash": "sha256-Df76yL1ljW9TTzO9DEBWvhyv8CNOBuUzxGEL4tc8C2E="
+    "version": "24.3.0",
+    "hash": "sha256-2khl480kzl1oLkbBhZbtI9mNxfXsm9gIF+XATXGjMHk="
   },
   {
     "pname": "ReactiveUI.Avalonia",
@@ -211,34 +211,34 @@
   },
   {
     "pname": "ReactiveUI.Core",
-    "version": "24.2.0",
-    "hash": "sha256-25IrK2JzRqxMuEPKK9SSIZp8DcXJBoHIN06y5fSBrN0="
+    "version": "24.3.0",
+    "hash": "sha256-MmrEtyQ/abuatVNdiXbsS85t8B2tNUOd7lyodSav4A8="
   },
   {
     "pname": "ReactiveUI.Disposables",
     "version": "7.1.0",
     "hash": "sha256-kJCbzrNwkrYHfVMMlDr0mnxlgs48JHnxKNtOzx583t8="
   },
-  {
-    "pname": "ReactiveUI.Disposables",
-    "version": "7.3.0",
-    "hash": "sha256-DqgiXKcS3Qq8H0V01IXr1jGc8q8I5CSBSXE2Fqc3iOo="
-  },
   {
     "pname": "ReactiveUI.Disposables",
     "version": "7.4.0",
     "hash": "sha256-EOEOcGHhoIIlu0cyRFdcJicD6/cO5TXY9FzXlDWs39Y="
   },
   {
-    "pname": "ReactiveUI.Primitives",
-    "version": "7.3.0",
-    "hash": "sha256-fj7Pk6MoEcR5WTsd6OJ42GHgh+NxwPSu5D8eIG/IqOQ="
+    "pname": "ReactiveUI.Disposables",
+    "version": "8.2.0",
+    "hash": "sha256-olmyT323D8ofetv+hEQsbWpZFR9cyYxD4QsCnqNmtmI="
   },
   {
     "pname": "ReactiveUI.Primitives",
     "version": "7.4.0",
     "hash": "sha256-Ohj8xPSfE3KKMKhtXM/0qs5/jz6QprtYTM+1nB/Xjc4="
   },
+  {
+    "pname": "ReactiveUI.Primitives",
+    "version": "8.2.0",
+    "hash": "sha256-pUsxPdceRbO6kme3SUQ+uyIsEsDg+QPFhtJQcU67U+s="
+  },
   {
     "pname": "ReactiveUI.Primitives.Avalonia",
     "version": "7.4.0",
@@ -246,13 +246,13 @@
   },
   {
     "pname": "ReactiveUI.Primitives.Core",
-    "version": "7.3.0",
-    "hash": "sha256-v6ExhrzO7kcdu68OUcGbFVVEYOixfQTsFUPy7kjWybI="
+    "version": "7.4.0",
+    "hash": "sha256-F4WW6j+jRC645mKp+UNGpDTUhw8g3HwLY0P3bhGWeBw="
   },
   {
     "pname": "ReactiveUI.Primitives.Core",
-    "version": "7.4.0",
-    "hash": "sha256-F4WW6j+jRC645mKp+UNGpDTUhw8g3HwLY0P3bhGWeBw="
+    "version": "8.2.0",
+    "hash": "sha256-rT0VOhio4/as2z0hmbnbdno/oTrPLsyAOaOWxI90eQ0="
   },
   {
     "pname": "ReactiveUI.SourceGenerators",
diff --git a/pkgs/by-name/v2/v2rayn/package.nix b/pkgs/by-name/v2/v2rayn/package.nix
index 1262b67b64aa..6763ebd9f2b3 100644
--- a/pkgs/by-name/v2/v2rayn/package.nix
+++ b/pkgs/by-name/v2/v2rayn/package.nix
@@ -26,13 +26,13 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "v2rayn";
-  version = "7.25.2";
+  version = "7.25.4";
 
   src = fetchFromGitHub {
     owner = "2dust";
     repo = "v2rayN";
     tag = finalAttrs.version;
-    hash = "sha256-iiTBEAEcTUDHFjaytuGxZfvDOKeccieDSWnHZU7u5to=";
+    hash = "sha256-WVLYGDw+jJ3VLwbgGFiHjSwzLdcFOC6weknogJo72SM=";
     fetchSubmodules = true;
   };
 
