From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/37] azure-cli-extensions.interconnect: init at 1.0.0b2
Date: Tue, 06 Oct 2026 09:05:10 +0000
Message-ID: <570816.patch.d54c9f777de4@nixpkgs.nixlore.dev>
In-Reply-To: <570816@nixpkgs.nixlore.dev>
References: <570816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570816/commits/d54c9f777de48f8c9d8f43e26a698225979f8da9
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/az/azure-cli/extensions-generated.json | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-generated.json b/pkgs/by-name/az/azure-cli/extensions-generated.json
index 98e1a7aab358..d17beac82ed2 100644
--- a/pkgs/by-name/az/azure-cli/extensions-generated.json
+++ b/pkgs/by-name/az/azure-cli/extensions-generated.json
@@ -671,6 +671,13 @@
     "hash": "sha256-EXf8KT3BGLRJt2HsLHKNOXVfw5Od6NS/2JzOG/shjoY=",
     "description": "Microsoft Azure Command-Line Tools Init Extension"
   },
+  "interconnect": {
+    "pname": "interconnect",
+    "version": "1.0.0b2",
+    "url": "https://azcliprod.blob.core.windows.net/cli-extensions/interconnect-1.0.0b2-py3-none-any.whl",
+    "hash": "sha256-nusq5PD8X5I1fjIaOdT3WS7iFRLfsNrpyBdVZNBBAVA=",
+    "description": "Microsoft Azure Command-Line Tools Interconnect Extension"
+  },
   "internet-analyzer": {
     "pname": "internet-analyzer",
     "version": "1.0.0b2",
