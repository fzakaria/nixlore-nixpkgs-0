From: "Jonathan Zeppettini" <jz@jz.bz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add jzbz
Date: Sat, 05 Dec 2026 09:20:30 +0000
Message-ID: <597861.patch.de145c198713@nixpkgs.nixlore.dev>
In-Reply-To: <597861@nixpkgs.nixlore.dev>
References: <597861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597861/commits/de145c198713ef78378f224262f4ac3474d0fc2f
X-GitHub-Login: jzbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 08ab82e12bda..92500fc49eaf 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15031,6 +15031,13 @@
     githubId = 48366877;
     name = "Julian";
   };
+  jzbz = {
+    email = "jz@jz.bz";
+    github = "jzbz";
+    githubId = 4731927;
+    name = "Jonathan Zeppettini";
+    keys = [ { fingerprint = "252B 901C 8885 3CF9 F939 2559 2497 38C8 641C 3359"; } ];
+  };
   jzellner = {
     email = "jeffz@eml.cc";
     github = "sofuture";
