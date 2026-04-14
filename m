From: "Leu" <61083894+leuflatworm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add leuflatworm
Date: Tue, 14 Apr 2026 17:12:08 +0000
Message-ID: <510025.patch.74d9aefffbc5@nixpkgs.nixlore.dev>
In-Reply-To: <510025@nixpkgs.nixlore.dev>
References: <510025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510025/commits/74d9aefffbc536b4776d9172d25fe81073f8b4a6
X-GitHub-Login: leuflatworm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added as maintainer of the new nixos/plasma6-mobile module introduced
in a following commit. Running NixOS on 2-in-1 convertible hardware
since 2020, with continued access to touchscreen devices suitable for
on-device testing of Plasma Mobile changes.
---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7c9429a23904..6aeec2b28713 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15239,6 +15239,12 @@
     githubId = 480920;
     name = "Luca Bruno";
   };
+  leuflatworm = {
+    email = "leu@mail.leuf.jp";
+    github = "leuflatworm";
+    githubId = 61083894;
+    name = "Leu";
+  };
   leungbk = {
     email = "leungbk@mailfence.com";
     github = "leungbk";
