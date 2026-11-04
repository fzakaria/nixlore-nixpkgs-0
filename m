From: "Else, Someone" <else@someonex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] maintainers/teams: document Connor & Daniel signing contracts
Date: Wed, 04 Nov 2026 23:18:46 +0000
Message-ID: <583373.patch.8431e2235980@nixpkgs.nixlore.dev>
In-Reply-To: <583373@nixpkgs.nixlore.dev>
References: <583373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583373/commits/8431e22359801d6358e306daed6ce13c946c4956
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 968bd4dda500..6303f47a32cf 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -229,10 +229,6 @@ with lib.maintainers;
     shortName = "cudaA";
     members = [
       SomeoneSerge
-      connorbaker
-      # dhoffer
-      # zimbatm?
-      # SC (part)?
     ];
     scope = ''
       Supporting GPU-Accelerated Scientific Computing.
@@ -252,7 +248,9 @@ with lib.maintainers;
     members = [
       YorikSar # Starting Autumn 2025
       GaetanLepage # Starting Winter 2026?
-      # Ron, Flox, Foundation, MODUS, Funders
+      connorbaker # Starting Spring 2026?
+      # dhoffer # Starting with Foundation contract
+      # Ron, Flox, Foundation, MODUS, Funders, SC
     ];
     scope = ''
       Package CUDA-enabled packages.
