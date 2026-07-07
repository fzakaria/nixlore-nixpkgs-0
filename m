From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/18] azure-cli-extensions.napster: init at 1.0.0b1
Date: Tue, 07 Jul 2026 09:42:38 +0000
Message-ID: <539213.patch.e0ec69ed67c2@nixpkgs.nixlore.dev>
In-Reply-To: <539213@nixpkgs.nixlore.dev>
References: <539213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539213/commits/e0ec69ed67c2305b09b64961ebd8b26925f0563e
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azure-cli/extensions-generated.json | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-generated.json b/pkgs/by-name/az/azure-cli/extensions-generated.json
index aa6e5023aae5..6fcc6d0025cb 100644
--- a/pkgs/by-name/az/azure-cli/extensions-generated.json
+++ b/pkgs/by-name/az/azure-cli/extensions-generated.json
@@ -811,6 +811,13 @@
     "hash": "sha256-q5tuqnN94FS1opr9oLx2LHFYuFX6PTDaBmuvrByXTsI=",
     "description": "Microsoft Azure Command-Line Tools MulticloudConnector Extension"
   },
+  "napster": {
+    "pname": "napster",
+    "version": "1.0.0b1",
+    "url": "https://azcliprod.blob.core.windows.net/cli-extensions/napster-1.0.0b1-py3-none-any.whl",
+    "hash": "sha256-gwnA5Wly3q12ylnbvkVOTEm/vxVJTEIgUVoS5j8Mzgk=",
+    "description": "Microsoft Azure Command-Line Tools Napster Extension"
+  },
   "network-analytics": {
     "pname": "network-analytics",
     "version": "1.0.0b1",
