From: "Francesco Masciari" <4310048+DunkelAmber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add dunkelamber
Date: Tue, 01 Dec 2026 21:35:20 +0000
Message-ID: <596291.patch.b4004c4c300b@nixpkgs.nixlore.dev>
In-Reply-To: <596291@nixpkgs.nixlore.dev>
References: <596291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596291/commits/b4004c4c300b426aaf465c10cbd1f642553643b6
X-GitHub-Login: DunkelAmber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 79b94da511cf..7ac140eea29d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8076,6 +8076,11 @@
       { fingerprint = "5DD7 C6F6 0630 F08E DAE7  4711 1525 585D 1B43 C62A"; }
     ];
   };
+  dunkelamber = {
+    github = "DunkelAmber";
+    githubId = 4310048;
+    name = "Francesco Masciari";
+  };
   dunxen = {
     email = "git@dunxen.dev";
     matrix = "@dunxen:x0f.org";
