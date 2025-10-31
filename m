From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/82] rPackages: CRAN and BioC update
Date: Fri, 31 Oct 2025 23:05:40 +0000
Message-ID: <457385.patch.9bf646b82991@nixpkgs.nixlore.dev>
In-Reply-To: <457385@nixpkgs.nixlore.dev>
References: <457385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457385/commits/9bf646b8299140df764b1ad36ae46b0c29474a7e
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/bioc-annotation-packages.json   |   290 +-
 .../r-modules/bioc-experiment-packages.json   |  1808 +-
 pkgs/development/r-modules/bioc-packages.json | 11358 +++++-----
 pkgs/development/r-modules/cran-packages.json | 18192 +++++++++-------
 4 files changed, 17739 insertions(+), 13909 deletions(-)

[nixlore: this patch is 2833641 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-annotation-packages.json b/pkgs/development/r-modules/bioc-annotation-packages.json
diff --git a/pkgs/development/r-modules/bioc-experiment-packages.json b/pkgs/development/r-modules/bioc-experiment-packages.json
diff --git a/pkgs/development/r-modules/bioc-packages.json b/pkgs/development/r-modules/bioc-packages.json
diff --git a/pkgs/development/r-modules/cran-packages.json b/pkgs/development/r-modules/cran-packages.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/9bf646b8299140df764b1ad36ae46b0c29474a7e.patch
