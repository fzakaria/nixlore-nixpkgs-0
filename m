From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/OWNERS: add booxter for thunderbird wrapper
Date: Fri, 16 Oct 2026 02:42:07 +0000
Message-ID: <574677.patch.46b0ca8fed64@nixpkgs.nixlore.dev>
In-Reply-To: <574677@nixpkgs.nixlore.dev>
References: <574677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574677/commits/46b0ca8fed6410c243ed803576a48c5c9e7d681a
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/ci/OWNERS b/ci/OWNERS
index 11bd668201ec..0a90db49836a 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -238,6 +238,7 @@ nixos/modules/installer/tools/nix-fallback-paths.nix  @Artturin @Ericson2314 @lo
 /pkgs/applications/networking/browsers/firefox/packages/firefox.nix @mweinelt
 /pkgs/applications/networking/browsers/firefox/packages/firefox-esr-*.nix @mweinelt
 /pkgs/applications/networking/browsers/chromium @emilylange @networkException
+/pkgs/applications/networking/mailreaders/thunderbird/wrapper.nix @booxter
 /nixos/tests/chromium.nix @emilylange @networkException
 
 # Certificate Authorities
