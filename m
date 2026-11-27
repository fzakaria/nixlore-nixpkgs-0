From: "yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] electron_43-bin: 43.8.12 -> 43.8.13
Date: Fri, 27 Nov 2026 09:30:30 +0000
Message-ID: <594040.patch.dd1b52c5d17c@nixpkgs.nixlore.dev>
In-Reply-To: <594040@nixpkgs.nixlore.dev>
References: <594040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594040/commits/dd1b52c5d17ccc8d5ea0c37b0480d4af1f728923
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v43.8.13
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.8.12...v43.8.13
---
 pkgs/development/tools/electron/binary/info.json | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index 983197beee64..cecebc38b43f 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -41,13 +41,13 @@
     },
     "43": {
         "hashes": {
-            "aarch64-darwin": "d48d1b50bb4afa3e96991c350cff5ef0d493731456b13c003bc4f354f5909dcb",
-            "aarch64-linux": "cccd700ca1ab77b7432752405b52ec11aee4c01295eb76d40857144127e7a908",
-            "armv7l-linux": "59f3fab2c6bf2050f428291d9534822eab9bbe47bacd5cf4d1df7ab765094f03",
-            "headers": "0l9b3mbr75y5vk6sr6czir26qz3vh2avrhjhmqxqrwfbifvvd16a",
-            "x86_64-linux": "737419891e0a749488c854db5d3b47f46ae128355566b5e7b916dd030c631663"
+            "aarch64-darwin": "82ed76b2e3e1c8c670e135e081aa6e3b72015e72b3829cc88427c272e5489d5e",
+            "aarch64-linux": "06480a3348efe145c02069b3469ff93f295802bd0a714a341ee67039091bf810",
+            "armv7l-linux": "3fa724976ad99d97719e5fba25e1c792b6b81cec0bf8329c52068bf8446dc8eb",
+            "headers": "05m7cs4vb7n0jz1syqb7a50fgs21y7p1gsxw2l6j5c75vzly44xq",
+            "x86_64-linux": "eeffe4c07910744a3548adf718e54a8275c067c66d734901788967466830ad11"
         },
-        "version": "43.8.12"
+        "version": "43.8.13"
     },
     "44": {
         "hashes": {
