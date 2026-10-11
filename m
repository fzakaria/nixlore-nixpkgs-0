From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] erlang-language-platform: 2026-08-10 -> 2026-10-14
Date: Sun, 11 Oct 2026 09:06:04 +0000
Message-ID: <572742.patch.b2b3822157f6@nixpkgs.nixlore.dev>
In-Reply-To: <572742@nixpkgs.nixlore.dev>
References: <572742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572742/commits/b2b3822157f63b7847f5d558b4675b22ff6148bb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../er/erlang-language-platform/hashes.json   | 30 +++++++++----------
 .../er/erlang-language-platform/package.nix   |  2 +-
 2 files changed, 16 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/er/erlang-language-platform/hashes.json b/pkgs/by-name/er/erlang-language-platform/hashes.json
index f135609256e7..50d557556d70 100644
--- a/pkgs/by-name/er/erlang-language-platform/hashes.json
+++ b/pkgs/by-name/er/erlang-language-platform/hashes.json
@@ -1,17 +1,17 @@
 {
-  "elp-linux-aarch64-unknown-linux-gnu-otp-27.3": "sha256-Cvcb1i6VmYt+V+3SCDFBtg7atR0KLamI5ucau4jNPzQ=",
-  "elp-linux-aarch64-unknown-linux-gnu-otp-28.5": "sha256-7t5xHHSqk9af06G2X7iPEBafy/+40vyDBIYDPYL1zO8=",
-  "elp-linux-aarch64-unknown-linux-gnu-otp-29": "sha256-kcmCh/VzhmB2blcuzcHf+bBtBB6tG0Y/BCLcW/xkmfw=",
-  "elp-linux-x86_64-unknown-linux-gnu-otp-27.3": "sha256-wOZyqDgbXqeH6UqHKEdWexDZtNAFPKEUj0sjb2GvPGM=",
-  "elp-linux-x86_64-unknown-linux-gnu-otp-28.5": "sha256-dzK/P1Ky/Ai29FQo+4oU7noT04rkWC5vtP7JF2zm4PA=",
-  "elp-linux-x86_64-unknown-linux-gnu-otp-29": "sha256-cR6oWbnJmOuZD55kfgMCnDqh37YbF35t5b+VxptiaVs=",
-  "elp-macos-aarch64-apple-darwin-otp-27.3": "sha256-cxepk07cQR6UOS1cxyDy4MGBEueVkGBniq701trN2fI=",
-  "elp-macos-aarch64-apple-darwin-otp-28.5": "sha256-KWAgiiSyuX5zbhVxs1Dbk68AEPkW0Tb5I5BKFXzAfFU=",
-  "elp-macos-aarch64-apple-darwin-otp-29": "sha256-vUSQZh30uF9lVByc4EIUI5ZzAEBIa981y13xsrrCJ2E=",
-  "elp-macos-x86_64-apple-darwin-otp-27.3": "sha256-18c5prI7p7/A/ISBYZ7FXkElfQjLeqixZJn7TE9eOOI=",
-  "elp-macos-x86_64-apple-darwin-otp-28.5": "sha256-NAKEm7HINV3/GM5R6Bzd1n7g/JDUSbnhpMjT0as41c4=",
-  "elp-macos-x86_64-apple-darwin-otp-29": "sha256-JFElTISq7vsN2Sg4f9WSflN3Z8JRwoK+8z1Ped1NJzs=",
-  "elp-windows-x86_64-pc-windows-msvc-otp-27.3": "sha256-bE7Zq3bJy7L2rns6jcBhIaSsbtqU0Tv3pjjTyxEbf04=",
-  "elp-windows-x86_64-pc-windows-msvc-otp-28.5": "sha256-q+FOz7aMR4sYZ0GHZRI5U0lzwjTfrTYoM6UZPCXpwho=",
-  "elp-windows-x86_64-pc-windows-msvc-otp-29": "sha256-DyZqYHURmrVcaZBWQTyowWLJA96m3tTuHFA0h1BXwew="
+  "elp-linux-aarch64-unknown-linux-gnu-otp-27.3": "sha256-KC9fJhBca8ZOF3RaOLpXGDAMUQctNK+7KgMWPbxKvHE=",
+  "elp-linux-aarch64-unknown-linux-gnu-otp-28.5": "sha256-LDCgSnRq4pQA8mBF6+0lJ3zwkVEkiObfpXJ+rHDWvrk=",
+  "elp-linux-aarch64-unknown-linux-gnu-otp-29.1": "sha256-wVt3YCItn+1Be5lnkM0UqvlJ++PvETJAvdwvp+c67CE=",
+  "elp-linux-x86_64-unknown-linux-gnu-otp-27.3": "sha256-eXMVYns3zaiCyPnBzWwSB3AKzK5QTiZR473fpK9NenM=",
+  "elp-linux-x86_64-unknown-linux-gnu-otp-28.5": "sha256-6TxLEKRGwzDB24WlPxAb/r6I0ZNzsSE1ZMkUlT3fXsA=",
+  "elp-linux-x86_64-unknown-linux-gnu-otp-29.1": "sha256-MlHy01UK3yjzNSloYQP6ux+/Cw5961zQa5PasGuGR+o=",
+  "elp-macos-aarch64-apple-darwin-otp-27.3": "sha256-sW/K43u64t7yFjpHee8J/r2ZBOwzgmmKADLhGMdwp9w=",
+  "elp-macos-aarch64-apple-darwin-otp-28.5": "sha256-58TAqYdvnhfIBkU2J9ifE7JdIrQ+BIERemk00qKDd9c=",
+  "elp-macos-aarch64-apple-darwin-otp-29.1": "sha256-MxHtxrTB1u18tqik4349jRn/6HnQBhYtM3U9LHL9zdQ=",
+  "elp-macos-x86_64-apple-darwin-otp-27.3": "sha256-AMr93bXImO0bBFEB9zE0tS/xU68V7uQsuomspty5fEI=",
+  "elp-macos-x86_64-apple-darwin-otp-28.5": "sha256-J/Xz6mq3IT8OPZqTJF3FmlAdksyF7bEajkIfC9zwXiQ=",
+  "elp-macos-x86_64-apple-darwin-otp-29.1": "sha256-LrSyp6F/+W9x/0Vhddt8DMJloc7h5hbdv7DAJ3G1HtA=",
+  "elp-windows-x86_64-pc-windows-msvc-otp-27.3": "sha256-5pIQoIRwgvzDFN9UqEA9sgZHD5a8WlrvgB6/Ji7dDP8=",
+  "elp-windows-x86_64-pc-windows-msvc-otp-28.5": "sha256-HfdAiWbr2WiQpcPAT16rZVMqcgQrfMdojirx9k3xm2M=",
+  "elp-windows-x86_64-pc-windows-msvc-otp-29.1": "sha256-o/VXnDnzfDU84ljsANxc3qBVDFauZXkgbt/NeGOGRuM="
 }
diff --git a/pkgs/by-name/er/erlang-language-platform/package.nix b/pkgs/by-name/er/erlang-language-platform/package.nix
index 96329bdcde1a..1359a923efef 100644
--- a/pkgs/by-name/er/erlang-language-platform/package.nix
+++ b/pkgs/by-name/er/erlang-language-platform/package.nix
@@ -33,7 +33,7 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "erlang-language-platform";
-  version = "2026-08-10";
+  version = "2026-10-14";
 
   src = fetchurl {
     url = "https://github.com/WhatsApp/erlang-language-platform/releases/download/${version}/${release_name}.tar.gz";
