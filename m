From: "penzboti" <penzboti@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] maintainers: add penzboti
Date: Wed, 19 Nov 2025 08:53:42 +0000
Message-ID: <463130.patch.9ea2f8b479e8@nixpkgs.nixlore.dev>
In-Reply-To: <463130@nixpkgs.nixlore.dev>
References: <463130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463130/commits/9ea2f8b479e8c0f8e614fb9a6de37cfe0736fcb5
X-GitHub-Login: penzboti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0d022c7f1dfa..e5e87db48709 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -20186,6 +20186,11 @@
     name = "pentane";
     keys = [ { fingerprint = "4231 75F6 8360 68C8 2ACB AEDA 63F4 EC2F FE55 0874"; } ];
   };
+  penzboti = {
+    github = "penzboti";
+    githubId = 50163206;
+    name = "penzboti";
+  };
   perchun = {
     name = "Perchun Pak";
     email = "nixpkgs@perchun.it";
