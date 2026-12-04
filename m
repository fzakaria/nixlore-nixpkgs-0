From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] ci/OWNERS: remove aanderse from php
Date: Fri, 04 Dec 2026 21:39:23 +0000
Message-ID: <597674.patch.4846400a6a81@nixpkgs.nixlore.dev>
In-Reply-To: <597674@nixpkgs.nixlore.dev>
References: <597674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597674/commits/4846400a6a81e5e85e8eb6b829d3d713b313027a
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/ci/OWNERS b/ci/OWNERS
index 0af3c47d5bb0..40c2bc6bfd45 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -384,12 +384,12 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 /pkgs/applications/editors/vscode/extensions
 
 # PHP interpreter, packages, extensions, tests and documentation
-/doc/languages-frameworks/php.section.md          @aanderse @ma27 @talyz @NixOS/documentation-team
-/nixos/tests/php                                  @aanderse @ma27 @talyz
-/pkgs/build-support/php/build-pecl.nix            @aanderse @ma27 @talyz
-/pkgs/development/interpreters/php       @jtojnar @aanderse @ma27 @talyz
-/pkgs/development/php-packages                    @aanderse @ma27 @talyz
-/pkgs/top-level/php-packages.nix         @jtojnar @aanderse @ma27 @talyz
+/doc/languages-frameworks/php.section.md          @ma27 @talyz @NixOS/documentation-team
+/nixos/tests/php                                  @ma27 @talyz
+/pkgs/build-support/php/build-pecl.nix            @ma27 @talyz
+/pkgs/development/interpreters/php       @jtojnar @ma27 @talyz
+/pkgs/development/php-packages                    @ma27 @talyz
+/pkgs/top-level/php-packages.nix         @jtojnar @ma27 @talyz
 
 # Docker tools
 /pkgs/build-support/docker                       @roberth @jhol
