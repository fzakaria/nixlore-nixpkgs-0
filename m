From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/PULL_REQUEST_TEMPLATE: check box for existing PRs
Date: Tue, 11 Aug 2026 14:40:30 +0000
Message-ID: <551515.patch.f29885370254@nixpkgs.nixlore.dev>
In-Reply-To: <551515@nixpkgs.nixlore.dev>
References: <551515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551515/commits/f29885370254a547a0ba28a157c2eb15f6dedbef
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/PULL_REQUEST_TEMPLATE.md | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
index 6fd8fc786a8d..fcb012d3e232 100644
--- a/.github/PULL_REQUEST_TEMPLATE.md
+++ b/.github/PULL_REQUEST_TEMPLATE.md
@@ -10,6 +10,7 @@ For new packages please briefly describe the package or provide a link to its ho
 
 <!-- Please check what applies. Note that these are not hard requirements but merely serve as information for reviewers. -->
 
+- [ ] This is not a duplicate of an existing PR.
 - Built on platform:
   - [ ] x86_64-linux
   - [ ] aarch64-linux
