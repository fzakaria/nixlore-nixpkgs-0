From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ci/owners: remove hsjobeki from redirects.json
Date: Mon, 15 Dec 2025 08:33:17 +0000
Message-ID: <470958.patch.5d51d498a166@nixpkgs.nixlore.dev>
In-Reply-To: <470958@nixpkgs.nixlore.dev>
References: <470958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470958/commits/5d51d498a1662736052825b1120959bbb9d1856f
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/ci/OWNERS b/ci/OWNERS
index 3f01805dc413..d75b4b22cabf 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -116,8 +116,8 @@ nixos/modules/installer/tools/nix-fallback-paths.nix  @NixOS/nix-team @raitobeza
 
 # NixOS Render Docs
 /pkgs/by-name/ni/nixos-render-docs @GetPsyched @hsjobeki
-/doc/redirects.json                @GetPsyched @hsjobeki
-/nixos/doc/manual/redirects.json   @GetPsyched @hsjobeki
+/doc/redirects.json                @GetPsyched
+/nixos/doc/manual/redirects.json   @GetPsyched
 
 # NixOS integration test driver
 /nixos/lib/test-driver  @tfc
