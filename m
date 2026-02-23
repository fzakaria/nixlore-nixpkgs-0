From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/28] azure-cli-extensions.keyvault-preview: init at 1.0.2
Date: Mon, 23 Feb 2026 14:05:32 +0000
Message-ID: <493336.patch.80aac2a85ac0@nixpkgs.nixlore.dev>
In-Reply-To: <493336@nixpkgs.nixlore.dev>
References: <493336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493336/commits/80aac2a85ac0e7f508ee164a61b708f67227a04d
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azure-cli/extensions-generated.json | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-generated.json b/pkgs/by-name/az/azure-cli/extensions-generated.json
index f419a11c79d2..accfb393c90e 100644
--- a/pkgs/by-name/az/azure-cli/extensions-generated.json
+++ b/pkgs/by-name/az/azure-cli/extensions-generated.json
@@ -608,6 +608,13 @@
     "hash": "sha256-SSW6qtKarGtCPsi88PWG4IWX5YzTQ9WoyNqiKbx8mok=",
     "description": "Microsoft Azure Command-Line Tools K8sRuntime Extension"
   },
+  "keyvault-preview": {
+    "pname": "keyvault-preview",
+    "version": "1.0.2",
+    "url": "https://azcliprod.blob.core.windows.net/cli-extensions/keyvault_preview-1.0.2-py3-none-any.whl",
+    "hash": "sha256-2O5Pzvs7z/So+CqgiLe+BOJuvClJIhQABGM4Cxsfmu0=",
+    "description": "Microsoft Azure Command-Line Tools Keyvault-preview Extension"
+  },
   "kusto": {
     "pname": "kusto",
     "version": "0.5.0",
