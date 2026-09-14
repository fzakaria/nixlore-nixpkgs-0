From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/43] electron_42-bin: 42.11.8 -> 42.11.10
Date: Mon, 14 Sep 2026 14:35:45 +0000
Message-ID: <563238.patch.7c31d834eb3c@nixpkgs.nixlore.dev>
In-Reply-To: <563238@nixpkgs.nixlore.dev>
References: <563238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563238/commits/7c31d834eb3cb086e13675320df82f1ee5c17eb9
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v42.11.10
- Diff: https://github.com/electron/electron/compare/refs/tags/v42.11.8...v42.11.10
---
 pkgs/development/tools/electron/binary/info.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index bbd24d3b0d95..1a5384de4dad 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -31,13 +31,13 @@
     },
     "42": {
         "hashes": {
-            "aarch64-darwin": "9e2d2d2c3706e522ba2b32556b7c9dd06a1c7b9925fc1c282f6f8563ac9b0f2f",
-            "aarch64-linux": "5bd33d00b85a6b88addab325f89cf0072d0be3986d803ec774a16c7b0b8662df",
-            "armv7l-linux": "73d6d5ca0f5914d3e2eec77a4ff2ee29dfc825f4b84c513ab395fe7b6d907b7e",
+            "aarch64-darwin": "ca313687fa2031ac729fa47841d73a6950763bed5bd7bc5403b561990911c0be",
+            "aarch64-linux": "74dfbe646ac85766e759c77bceda70015032a15d144b7f9418b3ca45869d339c",
+            "armv7l-linux": "756f9fc0c1446be41e869932c3aad17f974a748be1940dd309dae0bf19d82560",
             "headers": "01yk8qsddgpx89lggmsn0735kjkci4fqkfv300p39qm7pd4lwgs5",
-            "x86_64-linux": "2bb665f0884f4ce6b7eb4fa7e23435616458e61c6548c9bfcc69816126684e83"
+            "x86_64-linux": "300afdb17fca912d050876045d66f2118acb018f7111663c628587b656839985"
         },
-        "version": "42.11.8"
+        "version": "42.11.10"
     },
     "43": {
         "hashes": {
