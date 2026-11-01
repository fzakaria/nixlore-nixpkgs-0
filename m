From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] electron_45-bin: 45.2.1 -> 45.2.3
Date: Sun, 01 Nov 2026 20:44:00 +0000
Message-ID: <581928.patch.ca88678d86e3@nixpkgs.nixlore.dev>
In-Reply-To: <581928@nixpkgs.nixlore.dev>
References: <581928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581928/commits/ca88678d86e3bbd045b73bfff5c00ae8e313f214
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v45.2.3
- Diff: https://github.com/electron/electron/compare/refs/tags/v45.2.1...v45.2.3
---
 pkgs/development/tools/electron/binary/info.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index ad2b626e3607..20ddd77b7e1e 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -60,11 +60,11 @@
     },
     "45": {
         "hashes": {
-            "aarch64-darwin": "a9a1a0a5b64df714957f83467c84823cb34792205922c6f136550b2403605922",
-            "aarch64-linux": "e04e635e7312f4b361664e18319aefddbcaaebfdee9c8d9a521e520aa8d385bb",
-            "headers": "09p97lcjgcdlb71q3b6vmhx9xb8m2wpxhw77pinarjprkrgbldli",
-            "x86_64-linux": "616efc1ae4784af1a4f3f0e8774e73e7030e7bd1708da9d09bcf543dfa499beb"
+            "aarch64-darwin": "4d7c429064087a47b855d9bd06c76ead4819b7f02b385de232d4a5c37ecef55f",
+            "aarch64-linux": "397c060fd9da99ab72b78787d65545b432fcadf13ef6c96658e4f525692aae0f",
+            "headers": "0jpkayhvf7779fch0z85cwkpkx0x6vddbixlx6cch3xfj2xfvkqx",
+            "x86_64-linux": "a87fe741f6d121285117e574da6c9a2e65210d410123bbc04713b099add0263b"
         },
-        "version": "45.2.1"
+        "version": "45.2.3"
     }
 }
