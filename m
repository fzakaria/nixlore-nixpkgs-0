From: "Shivashis Padhi" <shivashispadhi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Change NixOS version 25.05 -> 25.11, to match the command afterwards
Date: Sat, 13 Dec 2025 14:16:49 +0000
Message-ID: <470443.patch.60e32e2021a6@nixpkgs.nixlore.dev>
In-Reply-To: <470443@nixpkgs.nixlore.dev>
References: <470443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470443/commits/60e32e2021a68b86de9416a0b4e78615226d002c
X-GitHub-Login: plant99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/installation/upgrading.chapter.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/installation/upgrading.chapter.md b/nixos/doc/manual/installation/upgrading.chapter.md
index 9bb391f0d26e..52bfd8ecd886 100644
--- a/nixos/doc/manual/installation/upgrading.chapter.md
+++ b/nixos/doc/manual/installation/upgrading.chapter.md
@@ -56,7 +56,7 @@ To switch to a different NixOS channel, do
 ```
 
 (Be sure to include the `nixos` parameter at the end.) For instance, to
-use the NixOS 25.05 stable channel:
+use the NixOS 25.11 stable channel:
 
 ```ShellSession
 # nix-channel --add https://channels.nixos.org/nixos-25.11 nixos
