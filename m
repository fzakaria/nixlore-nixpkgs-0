From: "Serhii Khoma" <sergey@nordicresults.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] agevault: add srghma as maintainer
Date: Sat, 08 Nov 2025 13:38:31 +0000
Message-ID: <459756.patch.975f1bcd390b@nixpkgs.nixlore.dev>
In-Reply-To: <459756@nixpkgs.nixlore.dev>
References: <459756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459756/commits/975f1bcd390b4cb55c3d0615952e9cae9922f880
X-GitHub-Login: srghma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 535ef1d43934..6b7196c59871 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -24676,6 +24676,12 @@
     githubId = 20484159;
     keys = [ { fingerprint = "F246 425A 7650 6F37 0552  BA8D DEA9 C405 09D9 65F5"; } ];
   };
+  srghma = {
+    email = "srghma@gmail.com";
+    github = "srghma";
+    githubId = 219769217;
+    name = "Serhii Khoma";
+  };
   srgom = {
     github = "SRGOM";
     githubId = 8103619;
