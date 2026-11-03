From: "Berk D. Demir" <bdd@mindcast.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _1password-gui: 8.12.42 -> 8.12.44
Date: Tue, 03 Nov 2026 20:54:14 +0000
Message-ID: <582824.patch.0dff3a32d5eb@nixpkgs.nixlore.dev>
In-Reply-To: <582824@nixpkgs.nixlore.dev>
References: <582824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582824/commits/0dff3a32d5eb9d130f252e9e935c791743978fe9
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_1/_1password-gui/sources.json | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/_1/_1password-gui/sources.json b/pkgs/by-name/_1/_1password-gui/sources.json
index 8e6c01379be2..da488724f734 100644
--- a/pkgs/by-name/_1/_1password-gui/sources.json
+++ b/pkgs/by-name/_1/_1password-gui/sources.json
@@ -1,28 +1,28 @@
 {
   "stable": {
     "linux": {
-      "version": "8.12.42",
+      "version": "8.12.44",
       "sources": {
         "x86_64": {
-          "url": "https://downloads.1password.com/linux/tar/stable/x86_64/1password-8.12.42.x64.tar.gz",
-          "hash": "sha256-LOZNG9U91v1ECHOaB50QvgGv81y06Orso9ybfGqEGN4="
+          "url": "https://downloads.1password.com/linux/tar/stable/x86_64/1password-8.12.44.x64.tar.gz",
+          "hash": "sha256-3iPSYBlx6zvRJXh7ljzgDmfSiQfoJt3RL3fJh4UUB4U="
         },
         "aarch64": {
-          "url": "https://downloads.1password.com/linux/tar/stable/aarch64/1password-8.12.42.arm64.tar.gz",
-          "hash": "sha256-tuKUmbr7KYqZK9kYKYBkYaRKttvPQDbePL690v7o/Sg="
+          "url": "https://downloads.1password.com/linux/tar/stable/aarch64/1password-8.12.44.arm64.tar.gz",
+          "hash": "sha256-UBRrsUvAEOhELLacFy74/yUBwHgp+xglQYjnFz65zXQ="
         }
       }
     },
     "darwin": {
-      "version": "8.12.42",
+      "version": "8.12.44",
       "sources": {
         "x86_64": {
-          "url": "https://downloads.1password.com/mac/1Password-8.12.42-x86_64.zip",
-          "hash": "sha256-EqgipT8uMzlBDT+8THvjurbP7GwEqwSQtnulJhjrUDM="
+          "url": "https://downloads.1password.com/mac/1Password-8.12.44-x86_64.zip",
+          "hash": "sha256-Pyx2bD71xyzqkbjk9rwapmo2MNr/mhpsvzLkDGg9Xx4="
         },
         "aarch64": {
-          "url": "https://downloads.1password.com/mac/1Password-8.12.42-aarch64.zip",
-          "hash": "sha256-TN+8YPp8tdQyGBd/uIt89AnH9Y9LMJLyzajwNMXuz5o="
+          "url": "https://downloads.1password.com/mac/1Password-8.12.44-aarch64.zip",
+          "hash": "sha256-mySxRkv0N4DwThr6+LB0LyFjypTbiwYgBZ56BaJJj6E="
         }
       }
     }
