From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "ci: add myself as a reviewer on anything in maintainers that's otherwise not maintained"
Date: Tue, 26 Aug 2025 16:27:45 +0000
Message-ID: <437175.patch.e6696ddb247f@nixpkgs.nixlore.dev>
In-Reply-To: <437175@nixpkgs.nixlore.dev>
References: <437175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437175/commits/e6696ddb247f303b7cf950f8783e339f7b32d8d0
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS | 1 -
 1 file changed, 1 deletion(-)

diff --git a/ci/OWNERS b/ci/OWNERS
index cb3b2869a9f1..856ca93675ca 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -19,7 +19,6 @@
 /.github/workflows                      @NixOS/nixpkgs-ci
 /ci                                     @NixOS/nixpkgs-ci
 /ci/OWNERS                              @infinisil @philiptaron
-/maintainers                            @philiptaron
 
 # Development support
 /.editorconfig @Mic92 @zowoq
