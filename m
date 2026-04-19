From: "Dominik Schwaiger" <mail@dominik-schwaiger.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add quio
Date: Sun, 19 Apr 2026 20:39:03 +0000
Message-ID: <511548.patch.cf99afe00bf1@nixpkgs.nixlore.dev>
In-Reply-To: <511548@nixpkgs.nixlore.dev>
References: <511548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511548/commits/cf99afe00bf14a6a43ee428483749bb3c99a2275
X-GitHub-Login: quiode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7b645f72ba32..ee75a4fa4a51 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -22351,6 +22351,14 @@
     github = "QuiNzX";
     githubId = 76129478;
   };
+  quio = {
+    name = "Dominik Schwaiger";
+    email = "mail@dominik-schwaiger.ch";
+    matrix = "@quio:matrix.dominik-schwaiger.ch";
+    github = "quiode";
+    githubId = 51075975;
+    keys = [ { fingerprint = "D9FE 655C CD52 8F80 3D27  8F75 F7E7 E19B C69F 7DF5"; } ];
+  };
   quodlibetor = {
     email = "quodlibetor@gmail.com";
     github = "quodlibetor";
