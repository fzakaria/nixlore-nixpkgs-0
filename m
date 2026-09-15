From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pnpm_12: 12.3.4 -> 12.4.1
Date: Tue, 15 Sep 2026 09:46:00 +0000
Message-ID: <563529.patch.23d8486cd48e@nixpkgs.nixlore.dev>
In-Reply-To: <563529@nixpkgs.nixlore.dev>
References: <563529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563529/commits/23d8486cd48e9fe19ab3c7bab4b521237276e391
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/pnpm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/pnpm/default.nix b/pkgs/development/tools/pnpm/default.nix
index 2f1e42419e25..4a00fadd35fe 100644
--- a/pkgs/development/tools/pnpm/default.nix
+++ b/pkgs/development/tools/pnpm/default.nix
@@ -53,9 +53,9 @@ let
       hash = "sha256-QKMlFaJVB/jyJt+74lOA4vBTlEwuzGTAwcuYtBy7ke8=";
     };
     "12" = {
-      version = "12.3.4";
-      srcHash = "sha256-EAF5ZeABBX4Wdn08OVria9zKcTIJ8i9EIjb9gsaCAo4=";
-      cargoHash = "sha256-I54W1Ig6mn3/BsBiL5qc8aUZmSY2IGEY2QSXG0V1W1w=";
+      version = "12.4.1";
+      srcHash = "sha256-+2mJQKxNOQ/n5e+3kgmVwmKFqBq18AWt7nhN7N5COzo=";
+      cargoHash = "sha256-nUhtmg0EHU/XMY0EWc/nsdnzbpLkHjPlAlXVMj0/zsI=";
     };
   };
 
