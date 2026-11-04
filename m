From: "Else, Someone" <else@someonex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] maintainers/cuda: document Gaetan finding employment
Date: Wed, 04 Nov 2026 23:18:45 +0000
Message-ID: <583373.patch.a805a7f0bab4@nixpkgs.nixlore.dev>
In-Reply-To: <583373@nixpkgs.nixlore.dev>
References: <583373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583373/commits/a805a7f0bab4067150cf28b2518d843f1ef3af52
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 5bf6c7c24230..968bd4dda500 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -230,7 +230,9 @@ with lib.maintainers;
     members = [
       SomeoneSerge
       connorbaker
-      GaetanLepage # Starting Autumn 2025
+      # dhoffer
+      # zimbatm?
+      # SC (part)?
     ];
     scope = ''
       Supporting GPU-Accelerated Scientific Computing.
@@ -249,7 +251,8 @@ with lib.maintainers;
     shortName = "cudaB";
     members = [
       YorikSar # Starting Autumn 2025
-      # MODUS
+      GaetanLepage # Starting Winter 2026?
+      # Ron, Flox, Foundation, MODUS, Funders
     ];
     scope = ''
       Package CUDA-enabled packages.
