From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/47] rPackages: CRAN and BioC update
Date: Tue, 07 Jul 2026 15:56:05 +0000
Message-ID: <539315.patch.e061c6a434fe@nixpkgs.nixlore.dev>
In-Reply-To: <539315@nixpkgs.nixlore.dev>
References: <539315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539315/commits/e061c6a434fe2c55508be4fdf815586f8c9ec863
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/bioc-experiment-packages.json   |    19 +-
 pkgs/development/r-modules/bioc-packages.json |   239 +-
 pkgs/development/r-modules/cran-packages.json | 12885 ++++++++++------
 3 files changed, 8386 insertions(+), 4757 deletions(-)

[nixlore: this patch is 1111311 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-experiment-packages.json b/pkgs/development/r-modules/bioc-experiment-packages.json
diff --git a/pkgs/development/r-modules/bioc-packages.json b/pkgs/development/r-modules/bioc-packages.json
diff --git a/pkgs/development/r-modules/cran-packages.json b/pkgs/development/r-modules/cran-packages.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/e061c6a434fe2c55508be4fdf815586f8c9ec863.patch
