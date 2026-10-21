From: "Berk D. Demir" <bdd@mindcast.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _1password-gui: 8.12.40 -> 8.12.42
Date: Wed, 21 Oct 2026 05:04:15 +0000
Message-ID: <576689.patch.c12eb7ae8e58@nixpkgs.nixlore.dev>
In-Reply-To: <576689@nixpkgs.nixlore.dev>
References: <576689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576689/commits/c12eb7ae8e58c2e285a31559b4a990d68776b290
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_1/_1password-gui/sources.json | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/_1/_1password-gui/sources.json b/pkgs/by-name/_1/_1password-gui/sources.json
index 75280a1eaa42..bf09d6f4a860 100644
--- a/pkgs/by-name/_1/_1password-gui/sources.json
+++ b/pkgs/by-name/_1/_1password-gui/sources.json
@@ -1,28 +1,28 @@
 {
   "stable": {
     "linux": {
-      "version": "8.12.40",
+      "version": "8.12.42",
       "sources": {
         "x86_64": {
-          "url": "https://downloads.1password.com/linux/tar/stable/x86_64/1password-8.12.40.x64.tar.gz",
-          "hash": "sha256-CulkXTG+eKj7V9FfSeX6TwtnoLNgh5ekEOj9NvAgYmY="
+          "url": "https://downloads.1password.com/linux/tar/stable/x86_64/1password-8.12.42.x64.tar.gz",
+          "hash": "sha256-LOZNG9U91v1ECHOaB50QvgGv81y06Orso9ybfGqEGN4="
         },
         "aarch64": {
-          "url": "https://downloads.1password.com/linux/tar/stable/aarch64/1password-8.12.40.arm64.tar.gz",
-          "hash": "sha256-dHbA/IIVM4zZ8wSxSCJogBD9jtVNXqQ2fAu79yhFvh4="
+          "url": "https://downloads.1password.com/linux/tar/stable/aarch64/1password-8.12.42.arm64.tar.gz",
+          "hash": "sha256-tuKUmbr7KYqZK9kYKYBkYaRKttvPQDbePL690v7o/Sg="
         }
       }
     },
     "darwin": {
-      "version": "8.12.40",
+      "version": "8.12.42",
       "sources": {
         "x86_64": {
-          "url": "https://downloads.1password.com/mac/1Password-8.12.40-x86_64.zip",
-          "hash": "sha256-F8qK0ed68QPmzymG0CjyEucfGRlct8YLu9MUJngnmH8="
+          "url": "https://downloads.1password.com/mac/1Password-8.12.42-x86_64.zip",
+          "hash": "sha256-EqgipT8uMzlBDT+8THvjurbP7GwEqwSQtnulJhjrUDM="
         },
         "aarch64": {
-          "url": "https://downloads.1password.com/mac/1Password-8.12.40-aarch64.zip",
-          "hash": "sha256-evGFgdOODNImOyNBhurtSxaE5VnhR9zOtL8/x37npUM="
+          "url": "https://downloads.1password.com/mac/1Password-8.12.42-aarch64.zip",
+          "hash": "sha256-TN+8YPp8tdQyGBd/uIt89AnH9Y9LMJLyzajwNMXuz5o="
         }
       }
     }
