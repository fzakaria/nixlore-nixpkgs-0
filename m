From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/4]_various:_Normalize_${version}_for_Perl_packages_N?= =?utf-8?q?=E2=80=93T?=
Date: Sat, 16 May 2026 22:14:15 +0000
Message-ID: <521110.patch.478d41bf4172@nixpkgs.nixlore.dev>
In-Reply-To: <521110@nixpkgs.nixlore.dev>
References: <521110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521110/commits/478d41bf41728259e809acdd8a496345318fe39e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- perlPackages.TAPParserSourceHandlerpgTAP 3.36 -> 3.37
---
 pkgs/top-level/perl-packages.nix | 2456 +++++++++++++++---------------
 1 file changed, 1228 insertions(+), 1228 deletions(-)

[nixlore: this patch is 296918 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/478d41bf41728259e809acdd8a496345318fe39e.patch
