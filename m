From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/26] azure-cli-extensions.computelimit: init at 1.0.0b1
Date: Mon, 13 Apr 2026 16:59:20 +0000
Message-ID: <509627.patch.61c0016a91fe@nixpkgs.nixlore.dev>
In-Reply-To: <509627@nixpkgs.nixlore.dev>
References: <509627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509627/commits/61c0016a91fe3bacfe94ba1364ea99a8e1512d75
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azure-cli/extensions-generated.json | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-generated.json b/pkgs/by-name/az/azure-cli/extensions-generated.json
index 6fef1084ca99..19f2e99782ca 100644
--- a/pkgs/by-name/az/azure-cli/extensions-generated.json
+++ b/pkgs/by-name/az/azure-cli/extensions-generated.json
@@ -216,6 +216,13 @@
     "hash": "sha256-GOcr3wcJ+FE/UUcvaoB90bWmdthmYZpDznaAtLr48LU=",
     "description": "Microsoft Azure Command-Line Tools Cloudhsm Extension"
   },
+  "computelimit": {
+    "pname": "computelimit",
+    "version": "1.0.0b1",
+    "url": "https://azcliprod.blob.core.windows.net/cli-extensions/computelimit-1.0.0b1-py3-none-any.whl",
+    "hash": "sha256-Om6Hp12RxcajwQDUL/APXQpNjZNsJin/ad93hPfTOCg=",
+    "description": "Microsoft Azure Command-Line Tools Computelimit Extension"
+  },
   "computeschedule": {
     "pname": "computeschedule",
     "version": "1.0.0b1",
