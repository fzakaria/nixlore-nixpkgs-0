From: "yvnth" <yashupress@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] maintainers: add yvnth as maintainer
Date: Sun, 13 Sep 2026 13:45:22 +0000
Message-ID: <562893.patch.eb933d07dd9c@nixpkgs.nixlore.dev>
In-Reply-To: <562893@nixpkgs.nixlore.dev>
References: <562893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562893/commits/eb933d07dd9ca5897177752e77d0ee3fed46e2a7
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6c00b8b06f14..7447b742bcc9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -32238,6 +32238,14 @@
     githubId = 65394961;
     name = "Yves Straten";
   };
+  yvnth = {
+    name = "Yashwanth Prasannakumar";
+    github = "yvnth";
+    githubId = 201552597;
+    email = "yashupress@gmail.com";
+    keys = [ { fingerprint = "D9AA B78D 42E1 4B5C 08C0  C2BE 9012 0221 65D9 7825"; } ];
+    matrix = "@yvnth:matrix.org";
+  };
   yzx9 = {
     email = "yuan.zx@outlook.com";
     github = "yzx9";
