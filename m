From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/37] azure-cli-extensions.mission: init at 1.0.0
Date: Tue, 06 Oct 2026 09:05:14 +0000
Message-ID: <570816.patch.3938e5a17f3e@nixpkgs.nixlore.dev>
In-Reply-To: <570816@nixpkgs.nixlore.dev>
References: <570816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570816/commits/3938e5a17f3e0b7bf48758c083dcdc03754b0be2
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/az/azure-cli/extensions-generated.json | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-generated.json b/pkgs/by-name/az/azure-cli/extensions-generated.json
index 018945631994..1b186a72588a 100644
--- a/pkgs/by-name/az/azure-cli/extensions-generated.json
+++ b/pkgs/by-name/az/azure-cli/extensions-generated.json
@@ -811,6 +811,13 @@
     "hash": "sha256-ZQAUxctPWu/2a5vqiF2WjcpeYRgO8EP6FGkcs7AgCgs=",
     "description": "Support for Azure Migrate preview"
   },
+  "mission": {
+    "pname": "mission",
+    "version": "1.0.0",
+    "url": "https://azcliprod.blob.core.windows.net/cli-extensions/mission-1.0.0-py3-none-any.whl",
+    "hash": "sha256-RL9txTK95Y1l9HtdHqGlY2H85Dov/CTZZ7v29hNaQm0=",
+    "description": "Microsoft Azure Command-Line Tools Mission Extension"
+  },
   "mixed-reality": {
     "pname": "mixed-reality",
     "version": "1.0.0b1",
