From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/18] electron_44-bin: 44.9.0 -> 44.9.1
Date: Mon, 19 Oct 2026 14:40:34 +0000
Message-ID: <576022.patch.fe77823c1708@nixpkgs.nixlore.dev>
In-Reply-To: <576022@nixpkgs.nixlore.dev>
References: <576022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576022/commits/fe77823c1708b7a01dfb2d887fc4738640d24ed3
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v44.9.1
- Diff: https://github.com/electron/electron/compare/refs/tags/v44.9.0...v44.9.1
---
 pkgs/development/tools/electron/binary/info.json | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index 9839abb92104..d8a334274628 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -51,11 +51,11 @@
     },
     "44": {
         "hashes": {
-            "aarch64-darwin": "12d873a5ae98a6598e730402e9278c5d132e97ea1a4405a7713bec2a3e83921f",
-            "aarch64-linux": "37fe4dfc34a6dd35d65816864cc6ba9484565cda5ad6d29022e0ee3969e0ea15",
+            "aarch64-darwin": "ff597552c9c7b0b16c39a7fb93a346ee7148afbd372ebcf0c18415482c49fbea",
+            "aarch64-linux": "16e1f8f7993ca45bc3c2594d75da9d0f3bbd66d691f8cc408747e135c49cb1ad",
             "headers": "0q32b3nnz6m4a58fbgrqb5riqz9kg1d58hkhfhq5nfs2fs2y9x13",
-            "x86_64-linux": "ecced7ecb55697f92ca870939c5988557faa8acd8c222c232cae5913d318c8b9"
+            "x86_64-linux": "994bc3664cc3ac55b50c21a58d345cf8322003d37f5439a81801e3267e6145e2"
         },
-        "version": "44.9.0"
+        "version": "44.9.1"
     }
 }
