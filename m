From: "Michael Stapelberg" <michael@stapelberg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add stapelberg
Date: Sun, 07 Sep 2025 12:34:47 +0000
Message-ID: <440920.patch.61db2b5480ab@nixpkgs.nixlore.dev>
In-Reply-To: <440920@nixpkgs.nixlore.dev>
References: <440920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440920/commits/61db2b5480abc92cc9ff189dcece65c01d138866
X-GitHub-Login: stapelberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 281368ab7a5d..83f9a1d8f01c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -24419,6 +24419,12 @@
     githubId = 7512804;
     name = "Martin Langlotz";
   };
+  stapelberg = {
+    name = "Michael Stapelberg";
+    github = "stapelberg";
+    githubId = 55506;
+    email = "michael+nix@stapelberg.ch";
+  };
   starcraft66 = {
     name = "Tristan Gosselin-Hane";
     email = "starcraft66@gmail.com";
