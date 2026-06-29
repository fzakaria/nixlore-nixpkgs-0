From: "BigflipBOT" <flipypr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers:add bigflipbot
Date: Mon, 29 Jun 2026 02:28:23 +0000
Message-ID: <536510.patch.a32b7a984aa4@nixpkgs.nixlore.dev>
In-Reply-To: <536510@nixpkgs.nixlore.dev>
References: <536510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536510/commits/a32b7a984aa4bd232353f4655de6a7eb50deee91
X-GitHub-Login: BigflipBOT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3b5e3f4959cf..5b35ca89e38b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3554,6 +3554,11 @@
     githubId = 28444296;
     name = "Benjamin Hougland";
   };
+  bigflipbot = {
+    name = "bigflipbot";
+    github = "bigflipbot";
+    githubId = 57315276;
+  };
   billewanick = {
     email = "bill@ewanick.com";
     github = "billewanick";
