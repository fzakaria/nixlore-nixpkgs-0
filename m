From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] floorp-bin: 12.21.0 -> 12.21.1
Date: Wed, 04 Nov 2026 11:58:45 +0000
Message-ID: <583166.patch.af5fb17d5c78@nixpkgs.nixlore.dev>
In-Reply-To: <583166@nixpkgs.nixlore.dev>
References: <583166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583166/commits/af5fb17d5c78af62dabc273e5c5ecf36e01ff606
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://blog.floorp.app/en/release/12.21.1/
Git changelog: https://github.com/Floorp-Projects/Floorp/compare/v12.21.0...v12.21.1

(cherry picked from commit fc1d3064ca7307f8d6d0205f2fabd16c9967d102)
Signed-off-by: Christoph Heiss <christoph@c8h4.io>
---
 .../fl/floorp-bin-unwrapped/sources.json       | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/fl/floorp-bin-unwrapped/sources.json b/pkgs/by-name/fl/floorp-bin-unwrapped/sources.json
index 57485460b28e..04f90d8b42ea 100644
--- a/pkgs/by-name/fl/floorp-bin-unwrapped/sources.json
+++ b/pkgs/by-name/fl/floorp-bin-unwrapped/sources.json
@@ -1,21 +1,21 @@
 {
-  "version": "12.21.0",
+  "version": "12.21.1",
   "sources": {
     "aarch64-linux": {
-      "url": "https://github.com/Floorp-Projects/Floorp/releases/download/v12.21.0/floorp-linux-aarch64.tar.xz",
-      "sha256": "3caa49bff3f1d3dc3ad724d6c69c0ee7b6060de5b5b26904a8e02b41c0d9df3b"
+      "url": "https://github.com/Floorp-Projects/Floorp/releases/download/v12.21.1/floorp-linux-aarch64.tar.xz",
+      "sha256": "e199206a5bc662dbfa05e0abeda1ad3a8d256681950b91ccef1e397a30bb46dc"
     },
     "x86_64-linux": {
-      "url": "https://github.com/Floorp-Projects/Floorp/releases/download/v12.21.0/floorp-linux-x86_64.tar.xz",
-      "sha256": "e3ff309b319ec50556c1d9cd4638fc443524160ac95c36febad4a359d3ffbcd4"
+      "url": "https://github.com/Floorp-Projects/Floorp/releases/download/v12.21.1/floorp-linux-x86_64.tar.xz",
+      "sha256": "7dcedcbfef747819153b0b9c541a9c1f4f4965b0720f16d5d237d39b0c30d613"
     },
     "aarch64-darwin": {
-      "url": "https://github.com/Floorp-Projects/Floorp/releases/download/v12.21.0/floorp-macOS-universal.dmg",
-      "sha256": "3bad837dbec78b2a247754f6f65b65ad49ced17774e93447908670ad8767be36"
+      "url": "https://github.com/Floorp-Projects/Floorp/releases/download/v12.21.1/floorp-macOS-universal.dmg",
+      "sha256": "e3520c1f553319ff704a821cbcc72dae49e544459843ba2e8fadaff8ce370629"
     },
     "x86_64-darwin": {
-      "url": "https://github.com/Floorp-Projects/Floorp/releases/download/v12.21.0/floorp-macOS-universal.dmg",
-      "sha256": "3bad837dbec78b2a247754f6f65b65ad49ced17774e93447908670ad8767be36"
+      "url": "https://github.com/Floorp-Projects/Floorp/releases/download/v12.21.1/floorp-macOS-universal.dmg",
+      "sha256": "e3520c1f553319ff704a821cbcc72dae49e544459843ba2e8fadaff8ce370629"
     }
   }
 }
