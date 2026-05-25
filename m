From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/28] rPackages: CRAN and BioC update
Date: Mon, 25 May 2026 00:22:53 +0000
Message-ID: <523821.patch.c8c8e732c76c@nixpkgs.nixlore.dev>
In-Reply-To: <523821@nixpkgs.nixlore.dev>
References: <523821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523821/commits/c8c8e732c76ce068fb033b29e47855698904aabf
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/bioc-annotation-packages.json   |    66 +-
 .../r-modules/bioc-experiment-packages.json   |  1857 +-
 pkgs/development/r-modules/bioc-packages.json | 10431 +++----
 pkgs/development/r-modules/cran-packages.json | 23667 ++++++++++------
 4 files changed, 20974 insertions(+), 15047 deletions(-)

[nixlore: this patch is 2995548 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-annotation-packages.json b/pkgs/development/r-modules/bioc-annotation-packages.json
diff --git a/pkgs/development/r-modules/bioc-experiment-packages.json b/pkgs/development/r-modules/bioc-experiment-packages.json
diff --git a/pkgs/development/r-modules/bioc-packages.json b/pkgs/development/r-modules/bioc-packages.json
diff --git a/pkgs/development/r-modules/cran-packages.json b/pkgs/development/r-modules/cran-packages.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/c8c8e732c76ce068fb033b29e47855698904aabf.patch
