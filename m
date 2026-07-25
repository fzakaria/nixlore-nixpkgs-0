From: =?utf-8?q?S=C3=A9bastien_Pos=C3=A9?= <sebastien.pose@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add pseb
Date: Sat, 25 Jul 2026 07:47:28 +0000
Message-ID: <545524.patch.9d5a76102684@nixpkgs.nixlore.dev>
In-Reply-To: <545524@nixpkgs.nixlore.dev>
References: <545524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545524/commits/9d5a761026847d8d4fe563150ca9ebfc66297e2e
X-GitHub-Login: pseb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 82b9098411a3..21f802f06acc 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -22885,6 +22885,12 @@
     matrix = "@pschmitt:one.ems.host";
     keys = [ { fingerprint = "9FBF 2ABF FB37 F7F3 F502  44E5 DC43 9C47 EACB 17F9"; } ];
   };
+  pseb = {
+    email = "sebastien.pose@gmail.com";
+    github = "pseb";
+    githubId = 983165;
+    name = "Sébastien Posé";
+  };
   pseudocc = {
     email = "pseudoc@163.com";
     github = "pseudocc";
