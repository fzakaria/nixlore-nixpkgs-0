From: "mood" <mood.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add no-mood
Date: Wed, 14 Oct 2026 20:50:17 +0000
Message-ID: <574139.patch.fdb8a558915f@nixpkgs.nixlore.dev>
In-Reply-To: <574139@nixpkgs.nixlore.dev>
References: <574139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574139/commits/fdb8a558915f123ece63b4272a91fb4f94ebed2a
X-GitHub-Login: no-mood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c46ab1c51582..b0ef9455810c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -21769,6 +21769,12 @@
     githubId = 1767648;
     name = "Nikolas Moya";
   };
+  no-mood = {
+    email = "mood.dev@pm.me";
+    github = "no-mood";
+    githubId = 74420740;
+    name = "mood";
+  };
   noaccos = {
     name = "Francesco Noacco";
     email = "francesco.noacco2000@gmail.com";
