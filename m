From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/ISSUE_TEMPLATE: Mark 26.11 stable
Date: Thu, 03 Dec 2026 09:42:56 +0000
Message-ID: <597006.patch.bc9382a466c5@nixpkgs.nixlore.dev>
In-Reply-To: <597006@nixpkgs.nixlore.dev>
References: <597006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597006/commits/bc9382a466c59fcf976b956457bf407398595cee
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 .github/ISSUE_TEMPLATE/01_bug_report.yml        | 4 ++--
 .github/ISSUE_TEMPLATE/02_bug_report_darwin.yml | 4 ++--
 .github/ISSUE_TEMPLATE/03_bug_report_nixos.yml  | 4 ++--
 .github/ISSUE_TEMPLATE/04_build_failure.yml     | 4 ++--
 .github/ISSUE_TEMPLATE/05_update_request.yml    | 4 ++--
 .github/ISSUE_TEMPLATE/06_module_request.yml    | 4 ++--
 6 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/.github/ISSUE_TEMPLATE/01_bug_report.yml b/.github/ISSUE_TEMPLATE/01_bug_report.yml
index 0be982667c64..afe79c62de1b 100644
--- a/.github/ISSUE_TEMPLATE/01_bug_report.yml
+++ b/.github/ISSUE_TEMPLATE/01_bug_report.yml
@@ -36,8 +36,8 @@ body:
       options:
         - "Please select a version."
         - "- Unstable (27.05)"
-        - "- Beta (26.11)"
-        - "- Stable (26.05)"
+        - "- Stable (26.11)"
+        - "- Previous Stable (26.05)"
       default: 0
     validations:
       required: true
diff --git a/.github/ISSUE_TEMPLATE/02_bug_report_darwin.yml b/.github/ISSUE_TEMPLATE/02_bug_report_darwin.yml
index 8b30d1e109e2..114b77bc1276 100644
--- a/.github/ISSUE_TEMPLATE/02_bug_report_darwin.yml
+++ b/.github/ISSUE_TEMPLATE/02_bug_report_darwin.yml
@@ -36,8 +36,8 @@ body:
       options:
         - "Please select a version."
         - "- Unstable (27.05)"
-        - "- Beta (26.11)"
-        - "- Stable (26.05)"
+        - "- Stable (26.11)"
+        - "- Previous Stable (26.05)"
       default: 0
     validations:
       required: true
diff --git a/.github/ISSUE_TEMPLATE/03_bug_report_nixos.yml b/.github/ISSUE_TEMPLATE/03_bug_report_nixos.yml
index ab335a192326..794092f12040 100644
--- a/.github/ISSUE_TEMPLATE/03_bug_report_nixos.yml
+++ b/.github/ISSUE_TEMPLATE/03_bug_report_nixos.yml
@@ -36,8 +36,8 @@ body:
       options:
         - "Please select a version."
         - "- Unstable (27.05)"
-        - "- Beta (26.11)"
-        - "- Stable (26.05)"
+        - "- Stable (26.11)"
+        - "- Previous Stable (26.05)"
       default: 0
     validations:
       required: true
diff --git a/.github/ISSUE_TEMPLATE/04_build_failure.yml b/.github/ISSUE_TEMPLATE/04_build_failure.yml
index b9db28fca685..7c90360fc034 100644
--- a/.github/ISSUE_TEMPLATE/04_build_failure.yml
+++ b/.github/ISSUE_TEMPLATE/04_build_failure.yml
@@ -38,8 +38,8 @@ body:
       options:
         - "Please select a version."
         - "- Unstable (27.05)"
-        - "- Beta (26.11)"
-        - "- Stable (26.05)"
+        - "- Stable (26.11)"
+        - "- Previous Stable (26.05)"
       default: 0
     validations:
       required: true
diff --git a/.github/ISSUE_TEMPLATE/05_update_request.yml b/.github/ISSUE_TEMPLATE/05_update_request.yml
index 54d3c729263c..59b06a32b3f0 100644
--- a/.github/ISSUE_TEMPLATE/05_update_request.yml
+++ b/.github/ISSUE_TEMPLATE/05_update_request.yml
@@ -38,8 +38,8 @@ body:
       options:
         - "Please select a version."
         - "- Unstable (27.05)"
-        - "- Beta (26.11)"
-        - "- Stable (26.05)"
+        - "- Stable (26.11)"
+        - "- Previous Stable (26.05)"
       default: 0
     validations:
       required: true
diff --git a/.github/ISSUE_TEMPLATE/06_module_request.yml b/.github/ISSUE_TEMPLATE/06_module_request.yml
index 67b3dbcd6932..2b18686b577d 100644
--- a/.github/ISSUE_TEMPLATE/06_module_request.yml
+++ b/.github/ISSUE_TEMPLATE/06_module_request.yml
@@ -36,8 +36,8 @@ body:
       options:
         - "Please select a version."
         - "- Unstable (27.05)"
-        - "- Beta (26.11)"
-        - "- Stable (26.05)"
+        - "- Stable (26.11)"
+        - "- Previous Stable (26.05)"
       default: 0
     validations:
       required: true
