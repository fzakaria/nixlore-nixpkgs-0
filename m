From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/owners: remove hsjobeki from redirects.json
Date: Mon, 15 Dec 2025 08:58:10 +0000
Message-ID: <470968.patch.e571036d0e3f@nixpkgs.nixlore.dev>
In-Reply-To: <470968@nixpkgs.nixlore.dev>
References: <470968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470968/commits/e571036d0e3fcb70f2a9e2c51a3426847d807a22
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/ci/OWNERS b/ci/OWNERS
index 19100d11b58e..b7654d1cb9b5 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -116,8 +116,8 @@ nixos/modules/installer/tools/nix-fallback-paths.nix  @NixOS/nix-team @raitobeza
 
 # NixOS Render Docs
 /pkgs/by-name/ni/nixos-render-docs @fricklerhandwerk @GetPsyched @hsjobeki
-/doc/redirects.json                @fricklerhandwerk @GetPsyched @hsjobeki
-/nixos/doc/manual/redirects.json   @fricklerhandwerk @GetPsyched @hsjobeki
+/doc/redirects.json                @fricklerhandwerk @GetPsyched
+/nixos/doc/manual/redirects.json   @fricklerhandwerk @GetPsyched
 
 # NixOS integration test driver
 /nixos/lib/test-driver  @tfc
