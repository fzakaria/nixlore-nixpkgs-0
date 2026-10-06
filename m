From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/37] azure-cli-extensions.foundry-cost-control: init at 1.0.0b2
Date: Tue, 06 Oct 2026 09:05:12 +0000
Message-ID: <570816.patch.a7d1da718ca5@nixpkgs.nixlore.dev>
In-Reply-To: <570816@nixpkgs.nixlore.dev>
References: <570816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570816/commits/a7d1da718ca5b6a8948621ddb6cf672c3c242a8a
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/az/azure-cli/extensions-generated.json | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-generated.json b/pkgs/by-name/az/azure-cli/extensions-generated.json
index 91c87e7abcf1..68bccd2d2b28 100644
--- a/pkgs/by-name/az/azure-cli/extensions-generated.json
+++ b/pkgs/by-name/az/azure-cli/extensions-generated.json
@@ -552,6 +552,13 @@
     "hash": "sha256-RjWu9LF27ji8M2uADiUjlJsnf+30DkCT+d1AU3EOf0s=",
     "description": "Microsoft Azure Command-Line Tools FootprintMonitoringManagementClient Extension"
   },
+  "foundry-cost-control": {
+    "pname": "foundry-cost-control",
+    "version": "1.0.0b2",
+    "url": "https://azcliprod.blob.core.windows.net/cli-extensions/foundry_cost_control-1.0.0b2-py3-none-any.whl",
+    "hash": "sha256-R2sz8yTIQr4TdTexzdxLLwNBmC7xruJaqA87sOFSoFA=",
+    "description": "Microsoft Azure Command-Line Tools -- Foundry Cost Control Extension"
+  },
   "front-door": {
     "pname": "front-door",
     "version": "2.3.0",
