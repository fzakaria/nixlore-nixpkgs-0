From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cutecosmic: 0.1-unstable-2026-03-25 -> 0-unstable-2026-03-25
Date: Thu, 07 May 2026 13:37:07 +0000
Message-ID: <517685.patch.a377c9f73f13@nixpkgs.nixlore.dev>
In-Reply-To: <517685@nixpkgs.nixlore.dev>
References: <517685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517685/commits/a377c9f73f130933433f3afefffc432d6e8a2dfc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cutecosmic/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cu/cutecosmic/package.nix b/pkgs/by-name/cu/cutecosmic/package.nix
index cbdd6ae9c449..edef6943858d 100644
--- a/pkgs/by-name/cu/cutecosmic/package.nix
+++ b/pkgs/by-name/cu/cutecosmic/package.nix
@@ -15,7 +15,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cutecosmic";
-  version = "0.1-unstable-2026-03-25";
+  version = "0-unstable-2026-03-25";
 
   src = fetchFromGitHub {
     owner = "IgKh";
