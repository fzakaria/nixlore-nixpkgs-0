From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doc/rl2611: mention LLVM bump
Date: Tue, 26 May 2026 20:01:03 +0000
Message-ID: <524570.patch.f7b4e1bb24a5@nixpkgs.nixlore.dev>
In-Reply-To: <524570@nixpkgs.nixlore.dev>
References: <524570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524570/commits/f7b4e1bb24a5a1089b74675fec7884fbca3dfbf7
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 627d57573989..2eec3844ec1a 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -4,6 +4,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- LLVM has been updated from 21 to 22.
+
 - The {file}`nixexprs.tar.xz` tarball will be discontinued together with Nixpkgs
   27.05 after 2027-12-31. Migrate to the {file}`nixexprs.tar.zst` tarball
   instead.
