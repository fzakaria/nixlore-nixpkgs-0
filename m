From: "Atemo-C" <c.roux1993@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] maintainers: add atemo-c
Date: Wed, 25 Mar 2026 21:24:35 +0000
Message-ID: <503510.patch.e748955b681a@nixpkgs.nixlore.dev>
In-Reply-To: <503510@nixpkgs.nixlore.dev>
References: <503510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503510/commits/e748955b681a0c62b563411ba1d4ed04eb6ab9f9
X-GitHub-Login: Atemo-C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c79cba377258..10d87f3928a6 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2532,6 +2532,11 @@
     name = "Dmitriy";
     keys = [ { fingerprint = "922D A6E7 58A0 FE4C FAB4 E4B2 FD26 6B81 0DF4 8DF2"; } ];
   };
+  atemo-c = {
+    name = "Atemo Cajaku";
+    github = "atemo-c";
+    githubId = "160250128";
+  };
   atemu = {
     name = "Atemu";
     email = "nixpkgs@mail.atemu.net";
