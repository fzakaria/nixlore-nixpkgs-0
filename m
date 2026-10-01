From: "yvnth" <yashupress@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add yvnth as maintainer
Date: Thu, 01 Oct 2026 23:51:09 +0000
Message-ID: <569236.patch.5b63e20e8711@nixpkgs.nixlore.dev>
In-Reply-To: <569236@nixpkgs.nixlore.dev>
References: <569236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569236/commits/5b63e20e8711efbfc6f3adc263d09beda05ed877
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit eb933d07dd9ca5897177752e77d0ee3fed46e2a7)
---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d4f4427934d9..f0859c5b4d03 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -30762,6 +30762,14 @@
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
