From: "CarefulRattleSnake" <209536500+trvorth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] maintainers: add trvorth
Date: Fri, 13 Nov 2026 04:02:22 +0000
Message-ID: <587500.patch.88823391c3e2@nixpkgs.nixlore.dev>
In-Reply-To: <587500@nixpkgs.nixlore.dev>
References: <587500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587500/commits/88823391c3e28e1b4801f6d630fc96a61c9ea2a1
X-GitHub-Login: trvorth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Register trvorth as a nixpkgs maintainer, for the new voiceio package.
---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4bf41c694010..a67db8c363a7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -30334,6 +30334,11 @@
     github = "Trundle";
     githubId = 332418;
   };
+  trvorth = {
+    name = "CarefulRattleSnake";
+    github = "trvorth";
+    githubId = 209536500;
+  };
   tsandrini = {
     email = "t@tsandrini.sh";
     name = "Tomáš Sandrini";
