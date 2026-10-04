From: "righita" <righita@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add righita
Date: Sun, 04 Oct 2026 21:32:22 +0000
Message-ID: <570293.patch.d77d5b9396f4@nixpkgs.nixlore.dev>
In-Reply-To: <570293@nixpkgs.nixlore.dev>
References: <570293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570293/commits/d77d5b9396f4d57190820980584c19bd62112128
X-GitHub-Login: KoNickss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f3254c6d38d6..bfaa551c70e2 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -24915,6 +24915,17 @@
     githubId = 14910534;
     name = "Riey";
   };
+  righita = {
+    email = "righita@disroot.org";
+    github = "KoNickss";
+    githubId = 61112636;
+    name = "Radu I. Ghita";
+
+    keys = [
+      { fingerprint = "C246 2D51 03FA 6059 E1E3  279C 9E92 99CD 96C6 5EC6"; }
+      { fingerprint = "467D 3CC9 3945 43AD C932  DEAC 0DC3 B5B7 F619 4E08"; }
+    ];
+  };
   rika = {
     email = "rika@paymentswit.ch";
     github = "ScarletHg";
