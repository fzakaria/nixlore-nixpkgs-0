From: "leo.ng" <137068225+chungyinleo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add chungyinleo
Date: Fri, 26 Dec 2025 18:45:15 +0000
Message-ID: <474398.patch.c9993c67654b@nixpkgs.nixlore.dev>
In-Reply-To: <474398@nixpkgs.nixlore.dev>
References: <474398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474398/commits/c9993c67654b9ad9d192bc7804f3e574886b3d6a
X-GitHub-Login: chungyinleo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maintainers: chungyinleo: remove email
---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 35856528656f..fa128e6e3ad2 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4863,6 +4863,11 @@
     githubId = 31200881;
     keys = [ { fingerprint = "5D03 A5E6 0754 A3E3 CA57 5037 E838 CED8 1CFF D3F9"; } ];
   };
+  chungyinleo = {
+    name = "chungyinleo";
+    github = "chungyinleo";
+    githubId = 137068225;
+  };
   chvp = {
     email = "nixpkgs@cvpetegem.be";
     matrix = "@charlotte:vanpetegem.me";
