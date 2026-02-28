From: "_farbzen" <60570640+farbzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: add farbzen
Date: Sat, 28 Feb 2026 20:44:45 +0000
Message-ID: <495301.patch.0b13f3c3269b@nixpkgs.nixlore.dev>
In-Reply-To: <495301@nixpkgs.nixlore.dev>
References: <495301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495301/commits/0b13f3c3269b449e4108fbe864092375e10f2c00
X-GitHub-Login: farbzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c304ebff9c23..7914592ad615 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8455,6 +8455,12 @@
     name = "Fang-Pen Lin";
     keys = [ { fingerprint = "7130 3454 A7CD 0F0A 941A  F9A3 2A26 9964 AD29 2131"; } ];
   };
+  farbzen = {
+    name = "Fabian Meier";
+    github = "farbzen";
+    githubId = 60570640;
+    email = "dev@farbzen.de";
+  };
   farcaller = {
     name = "Vladimir Pouzanov";
     email = "farcaller@gmail.com";
