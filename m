From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci: add @philiptaron as a reviewer on anything in maintainers that's otherwise not maintained
Date: Fri, 22 Aug 2025 22:04:52 +0000
Message-ID: <436001.patch.9fd881d31d65@nixpkgs.nixlore.dev>
In-Reply-To: <436001@nixpkgs.nixlore.dev>
References: <436001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436001/commits/9fd881d31d65d8be2458c1dd1f70bba7fd17b751
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anyway, I keep picturing all these little kids playing some game in this big field of rye and all. Thousands of little kids, and nobody’s around―nobody big, I mean―except me. And I’m standing on the edge of some crazy cliff. What I have to do, I have to catch everybody if they start to go over the cliff―I mean if they’re running and they don’t look where they’re going I have to come out from somewhere and catch them. That’s all I’d do all day. I’d just be the catcher in the rye and all. I know it’s crazy, but that’s the only thing I’d really like to be. I know it’s crazy.
---
 ci/OWNERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/ci/OWNERS b/ci/OWNERS
index 856ca93675ca..cb3b2869a9f1 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -19,6 +19,7 @@
 /.github/workflows                      @NixOS/nixpkgs-ci
 /ci                                     @NixOS/nixpkgs-ci
 /ci/OWNERS                              @infinisil @philiptaron
+/maintainers                            @philiptaron
 
 # Development support
 /.editorconfig @Mic92 @zowoq
