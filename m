From: "wrench-exile-legacy" <user@wrench-exile-legacy.site>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] maintainers: add wrench-exile-legacy
Date: Tue, 12 May 2026 14:35:22 +0000
Message-ID: <519449.patch.ea93e0d40cf9@nixpkgs.nixlore.dev>
In-Reply-To: <519449@nixpkgs.nixlore.dev>
References: <519449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519449/commits/ea93e0d40cf91fb0f9c52dddc614850b70dda080
X-GitHub-Login: wrench-exile-legacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2e12985a6319..121f82470de8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -29793,6 +29793,12 @@
       { fingerprint = "34DB 8D31 F782 2B61 FF06  9503 8B5C 43DC 9105 2999"; }
     ];
   };
+  wrench-exile-legacy = {
+    email = "user@wrench-exile-legacy.site";
+    github = "wrench-exile-legacy";
+    githubId = 280737824;
+    name = "wrench";
+  };
   wrmilling = {
     name = "Winston R. Milling";
     email = "Winston@Milli.ng";
