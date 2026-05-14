From: "Lily" <voidlily@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add voidlily
Date: Thu, 14 May 2026 22:14:33 +0000
Message-ID: <520225.patch.aaf67a701840@nixpkgs.nixlore.dev>
In-Reply-To: <520225@nixpkgs.nixlore.dev>
References: <520225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520225/commits/aaf67a701840cc21acb39f0cd8a2e9b0b2f0fd5e
X-GitHub-Login: voidlily
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 59fe70cb9843..adf46e8a006e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -29236,6 +29236,12 @@
     githubId = 45292658;
     name = "Julius Schmitt";
   };
+  voidlily = {
+    github = "voidlily";
+    githubId = 221749;
+    name = "voidlily";
+    keys = [ { fingerprint = "E735 CD3F A78C 0919 4012  ADF3 3FBF B3CC E12E 7D19"; } ];
+  };
   voidnoi = {
     email = "voidnoi@proton.me";
     github = "VoidNoi";
