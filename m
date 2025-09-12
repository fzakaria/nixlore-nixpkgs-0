From: "Quote" <123989069+Silk-OT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] Update maintainer-list.nix
Date: Fri, 12 Sep 2025 21:48:07 +0000
Message-ID: <442488.patch.814899eded8f@nixpkgs.nixlore.dev>
In-Reply-To: <442488@nixpkgs.nixlore.dev>
References: <442488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442488/commits/814899eded8ffbc6ef0e095411e6a1b9730713d5
X-GitHub-Login: quotejericho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added myself (Silk-OT) as a maintainer
---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index db89197feb77..298ea0dc79c8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -23793,9 +23793,15 @@
     keys = [ { fingerprint = "ADF4 C13D 0E36 1240 BD01  9B51 D1DE 6D7F 6936 63A5"; } ];
   };
   Silk-OT = {
+<<<<<<< HEAD
     name = "Quote";
     email = "quotesilk@proton.me";
     github = "Silk-OT";
+=======
+    name = "Quote"
+    email = "quotesilk@proton.me"
+    github = "Silk-OT"
+>>>>>>> 9806c7cbbef9 (Update maintainer-list.nix)
     githubId = 123989069;
   };
   silky = {
