From: "Cleeyv" <cleeyv@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/team-list: remove cleeyv from jitsi
Date: Mon, 20 Oct 2025 11:09:29 +0000
Message-ID: <453824.patch.2f39da36f8e6@nixpkgs.nixlore.dev>
In-Reply-To: <453824@nixpkgs.nixlore.dev>
References: <453824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453824/commits/2f39da36f8e6f4b271a238cf5487cc1ca42ea1e6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6ad7476b1547f096f3503e476d32bc6668d83d9f)
---
 maintainers/team-list.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 3e26e1bf944d..1ff7ae963868 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -638,7 +638,6 @@ with lib.maintainers;
 
   jitsi = {
     members = [
-      cleeyv
       novmar
       ryantm
       lassulus
