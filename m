From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] azure-cli-extensions.redisenterprise: remove leftover in automated exts
Date: Tue, 03 Mar 2026 15:53:12 +0000
Message-ID: <496255.patch.6b8eaa905d5f@nixpkgs.nixlore.dev>
In-Reply-To: <496255@nixpkgs.nixlore.dev>
References: <496255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496255/commits/6b8eaa905d5f3b2afc12c87a9a38f7bc969f0944
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/az/azure-cli/extensions-generated.json | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/by-name/az/azure-cli/extensions-generated.json b/pkgs/by-name/az/azure-cli/extensions-generated.json
index ca0f8421b9ac..6fef1084ca99 100644
--- a/pkgs/by-name/az/azure-cli/extensions-generated.json
+++ b/pkgs/by-name/az/azure-cli/extensions-generated.json
@@ -902,13 +902,6 @@
     "hash": "sha256-i0w0dd8MNUTbzCjkh161sWPXK0Cv9CUKr9rZQYDD+ZU=",
     "description": "Microsoft Azure Command-Line Tools AzureQuotaExtensionAPI Extension"
   },
-  "redisenterprise": {
-    "pname": "redisenterprise",
-    "version": "1.3.0",
-    "url": "https://azcliprod.blob.core.windows.net/cli-extensions/redisenterprise-1.3.0-py3-none-any.whl",
-    "hash": "sha256-53kvBZJxKFcjFnGu6VzALidEx2MexVaoZDLW/4tsckY=",
-    "description": "Microsoft Azure Command-Line Tools RedisEnterprise Extension"
-  },
   "reservation": {
     "pname": "reservation",
     "version": "0.3.1",
