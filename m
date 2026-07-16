From: "Adrian Sieber" <mail@adriansieber.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add ad-si
Date: Thu, 16 Jul 2026 20:27:31 +0000
Message-ID: <542702.patch.56d565c8fe87@nixpkgs.nixlore.dev>
In-Reply-To: <542702@nixpkgs.nixlore.dev>
References: <542702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542702/commits/56d565c8fe87516ce11b0009a8d1ebeba7557bc8
X-GitHub-Login: ad-si
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 25fc6ed7a114..a495a81a2338 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -611,6 +611,11 @@
       { fingerprint = "CE85 54F7 B9BC AC0D D648  5661 AB5F C04C 3C94 443F"; }
     ];
   };
+  ad-si = {
+    name = "Adrian Sieber";
+    github = "ad-si";
+    githubId = 36796532;
+  };
   ad030 = {
     name = "Alex Dam";
     github = "ad030";
