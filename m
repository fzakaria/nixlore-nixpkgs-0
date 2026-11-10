From: "absintheg" <289622555+absintheg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/37] nixos-firewall-tool: remove trailing line
Date: Tue, 10 Nov 2026 21:21:42 +0000
Message-ID: <586412.patch.a0448d9afbfc@nixpkgs.nixlore.dev>
In-Reply-To: <586412@nixpkgs.nixlore.dev>
References: <586412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586412/commits/a0448d9afbfcc3430747716070302d86f9654d2f
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool b/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool
index 792af6e14bf5..ae1ab6556ab3 100755
--- a/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool
+++ b/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool
@@ -113,4 +113,3 @@ case $1 in
     exit 1
   ;;
 esac
-
