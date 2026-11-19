From: "Sean Buckley" <sean.bck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ci/OWNERS: add Brave browser maintainers to Brave packages
Date: Thu, 19 Nov 2026 21:19:23 +0000
Message-ID: <590610.patch.f08e23a7cf57@nixpkgs.nixlore.dev>
In-Reply-To: <590610@nixpkgs.nixlore.dev>
References: <590610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590610/commits/f08e23a7cf578b3e713e36be453faae47fbd2e02
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ad92a58fd6307593baacaeeda3d6d29a2f190f75)
---
 ci/OWNERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/ci/OWNERS b/ci/OWNERS
index 62dcb4ee4c65..a650e893429d 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -244,6 +244,7 @@ nixos/modules/installer/tools/nix-fallback-paths.nix  @Artturin @Ericson2314 @lo
 /pkgs/applications/networking/browsers/firefox/update.nix
 /pkgs/applications/networking/browsers/firefox/packages/firefox.nix @mweinelt
 /pkgs/applications/networking/browsers/firefox/packages/firefox-esr-*.nix @mweinelt
+/pkgs/applications/networking/browsers/brave @bachp @buckley310 @JeffLabonte @rachalaraj @uskudnik
 /pkgs/applications/networking/browsers/chromium @emilylange @networkException
 /nixos/tests/chromium.nix @emilylange @networkException
 
