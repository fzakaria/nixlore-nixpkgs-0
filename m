From: "Marek Skrobacki" <skrobul@skrobul.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add skrobul
Date: Mon, 02 Mar 2026 11:57:52 +0000
Message-ID: <495809.patch.f07c98cda614@nixpkgs.nixlore.dev>
In-Reply-To: <495809@nixpkgs.nixlore.dev>
References: <495809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495809/commits/f07c98cda61469a961a92d13b006d0a71273039b
X-GitHub-Login: skrobul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 97e68fa9c412..6297be422110 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -24976,6 +24976,13 @@
     name = "Sebastian Kowalak";
     matrix = "@scl:tchncs.de";
   };
+  skrobul = {
+    github = "skrobul";
+    githubId = 183976;
+    name = "Marek Skrobacki";
+    email = "skrobul@skrobul.com";
+    keys = [ { fingerprint = "FB53 541D E519 8620 9807  D91C 5D96 65C7 E748 CCD7"; } ];
+  };
   skwig = {
     name = "skwig";
     github = "skwig";
