From: "drew" <me@andrinoff.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add andrinoff
Date: Mon, 11 May 2026 09:30:42 +0000
Message-ID: <518988.patch.d8051b24753d@nixpkgs.nixlore.dev>
In-Reply-To: <518988@nixpkgs.nixlore.dev>
References: <518988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518988/commits/d8051b24753d6d57bc4a6c0bbdd8d527af90ed22
X-GitHub-Login: andrinoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: drew <me@andrinoff.com>
---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7e0c716221da..eb1fc512d43a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1796,6 +1796,12 @@
     matrix = "@andrewzah:matrix.abare.party";
     keys = [ { fingerprint = "D87B D9DC F11B ACD6 CDB4 0CB2 1373 2FB1 3E61 E0BE"; } ];
   };
+  andrinoff = {
+    name = "Drew Smirnoff";
+    email = "me@andrinoff.com";
+    github = "andrinoff";
+    githubId = 175145001;
+  };
   Andy3153 = {
     name = "Andrei Dobrete";
     email = "andy3153@protonmail.com";
