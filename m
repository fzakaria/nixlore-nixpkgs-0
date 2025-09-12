From: "Quote" <123989069+Silk-OT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] Update maintainer-list.nix
Date: Fri, 12 Sep 2025 21:48:02 +0000
Message-ID: <442488.patch.9806c7cbbef9@nixpkgs.nixlore.dev>
In-Reply-To: <442488@nixpkgs.nixlore.dev>
References: <442488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442488/commits/9806c7cbbef9badb44e210a0a77f6dcd2174620b
X-GitHub-Login: quotejericho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added myself (Silk-OT) as a maintainer
---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 347b35e84e6d..51aa6744dee8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -23792,6 +23792,12 @@
     name = "Nikolay Korotkiy";
     keys = [ { fingerprint = "ADF4 C13D 0E36 1240 BD01  9B51 D1DE 6D7F 6936 63A5"; } ];
   };
+  Silk-OT = {
+    name = "Quote"
+    email = "quotesilk@proton.me"
+    github = "Silk-OT"
+    githubId = 123989069;
+  };
   silky = {
     name = "Noon van der Silk";
     email = "noonsilk+nixpkgs@gmail.com";
