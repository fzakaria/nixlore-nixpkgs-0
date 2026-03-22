From: "Siphcy" <boxpinton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add siphcy
Date: Sun, 22 Mar 2026 09:43:05 +0000
Message-ID: <502158.patch.1d14494a48a7@nixpkgs.nixlore.dev>
In-Reply-To: <502158@nixpkgs.nixlore.dev>
References: <502158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502158/commits/1d14494a48a79a71edb805e53066a0ef9a4e7893
X-GitHub-Login: Siphcy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maintainers: fixed id type
---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index fca8333325bf..09a6c947271b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -25080,6 +25080,11 @@
     githubId = 42943030;
     email = "ayfpan@ucla.edu";
   };
+  siphcy = {
+    name = "Siphcy";
+    github = "Siphcy";
+    githubId = 97303914;
+  };
   sir4ur0n = {
     github = "sir4ur0n";
     githubId = 1204125;
