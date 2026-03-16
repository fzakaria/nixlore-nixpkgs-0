From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] rPackages: CRAN and BioC update
Date: Mon, 16 Mar 2026 23:09:19 +0000
Message-ID: <500546.patch.77a15389697c@nixpkgs.nixlore.dev>
In-Reply-To: <500546@nixpkgs.nixlore.dev>
References: <500546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500546/commits/77a15389697c2c73ca8edaa4cb8e121c1bc50dc3
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/bioc-annotation-packages.json   |    8 +-
 .../r-modules/bioc-experiment-packages.json   |    8 +-
 pkgs/development/r-modules/bioc-packages.json |  400 +-
 pkgs/development/r-modules/cran-packages.json | 9319 ++++++++++-------
 4 files changed, 5819 insertions(+), 3916 deletions(-)

[nixlore: this patch is 849942 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-annotation-packages.json b/pkgs/development/r-modules/bioc-annotation-packages.json
diff --git a/pkgs/development/r-modules/bioc-experiment-packages.json b/pkgs/development/r-modules/bioc-experiment-packages.json
diff --git a/pkgs/development/r-modules/bioc-packages.json b/pkgs/development/r-modules/bioc-packages.json
diff --git a/pkgs/development/r-modules/cran-packages.json b/pkgs/development/r-modules/cran-packages.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/77a15389697c2c73ca8edaa4cb8e121c1bc50dc3.patch
