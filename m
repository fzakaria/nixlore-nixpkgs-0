From: "Morozov Nikita" <nikitwww@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] uboot: add ubootOrangePi5Ultra to all-packages.nix
Date: Wed, 18 Feb 2026 23:24:11 +0000
Message-ID: <491907.patch.ec29edd3e213@nixpkgs.nixlore.dev>
In-Reply-To: <491907@nixpkgs.nixlore.dev>
References: <491907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491907/commits/ec29edd3e213cb44e9e438c034d1ae99eee990c7
X-GitHub-Login: NikitosKey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 321356f1ae1b..e2a22036f114 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9383,6 +9383,7 @@ with pkgs;
     ubootOrangePi3
     ubootOrangePi3B
     ubootOrangePi5
+    ubootOrangePi5Ultra
     ubootOrangePi5Max
     ubootOrangePi5Plus
     ubootOrangePiPc
