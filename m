From: "Sean Buckley" <sean.bck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ci/OWNERS: add Brave browser maintainers to Brave packages
Date: Wed, 18 Nov 2026 22:14:38 +0000
Message-ID: <590103.patch.ad92a58fd630@nixpkgs.nixlore.dev>
In-Reply-To: <590103@nixpkgs.nixlore.dev>
References: <590103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590103/commits/ad92a58fd6307593baacaeeda3d6d29a2f190f75
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/ci/OWNERS b/ci/OWNERS
index f7416f155754..0af3c47d5bb0 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -243,6 +243,7 @@ nixos/modules/installer/tools/nix-fallback-paths.nix  @Artturin @Ericson2314 @lo
 /pkgs/applications/networking/browsers/firefox/update.nix
 /pkgs/applications/networking/browsers/firefox/packages/firefox.nix @mweinelt
 /pkgs/applications/networking/browsers/firefox/packages/firefox-esr-*.nix @mweinelt
+/pkgs/applications/networking/browsers/brave @bachp @buckley310 @JeffLabonte @rachalaraj @uskudnik
 /pkgs/applications/networking/browsers/chromium @emilylange @networkException
 /pkgs/applications/networking/mailreaders/thunderbird/wrapper.nix @booxter
 /nixos/tests/chromium.nix @emilylange @networkException
