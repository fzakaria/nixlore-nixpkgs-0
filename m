From: "Nettika" <nettika@leaf.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add nettika
Date: Tue, 10 Feb 2026 04:14:48 +0000
Message-ID: <488944.patch.9a614a745bb9@nixpkgs.nixlore.dev>
In-Reply-To: <488944@nixpkgs.nixlore.dev>
References: <488944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488944/commits/9a614a745bb90d570c9251cb0b238653564fb755
X-GitHub-Login: nettika-cat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5882858362d9..f005adddb5fb 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18785,6 +18785,13 @@
     github = "netthier";
     githubId = 66856670;
   };
+  nettika = {
+    email = "nettika@leaf.ninja";
+    name = "Nettika";
+    github = "nettika-cat";
+    githubId = 131948390;
+    keys = [ { fingerprint = "6AC6 0C6F FA92 94AD AEA7  8C03 C357 EE70 D502 7BCC"; } ];
+  };
   networkexception = {
     name = "networkException";
     email = "nix@nwex.de";
