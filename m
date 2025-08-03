From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .git-blame-ignore-revs: add reformat/merge of haskell-updates branch
Date: Sun, 03 Aug 2025 09:47:49 +0000
Message-ID: <430582.patch.c1a717d7f9bc@nixpkgs.nixlore.dev>
In-Reply-To: <430582@nixpkgs.nixlore.dev>
References: <430582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430582/commits/c1a717d7f9bca54905dfe770884ff864e3f02aa1
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .git-blame-ignore-revs | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index d7c6649e1125..a492595f6609 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -264,6 +264,9 @@ a4f7e161b380b35b2f7bc432659a95fd71254ad8
 # haskellPackages.hercules-ci-agent (cabal2nix -> nixfmt-rfc-style)
 9314da7ee8d2aedfb15193b8c489da51efe52bb5
 
+# haskell-updates: nixfmt-rfc-style
+9e296dcf846294e0aa94af7d3235e82eee7fe055
+
 # nix-builder-vm: nixfmt-rfc-style
 a034fb50f79816c6738fb48b48503b09ea3b0132
 
