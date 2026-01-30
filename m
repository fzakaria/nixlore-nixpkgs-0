From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] linux_testing: 6.19-rc6 -> 6.19-rc7
Date: Fri, 30 Jan 2026 10:46:59 +0000
Message-ID: <485289.patch.9e4bb147af0d@nixpkgs.nixlore.dev>
In-Reply-To: <485289@nixpkgs.nixlore.dev>
References: <485289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485289/commits/9e4bb147af0dc85488bf1b163b3ba7ea521e6e6b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b2e2c65c4807422f13f063bf28d63ee4672adbe7)
---
 pkgs/os-specific/linux/kernel/kernels-org.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index 596f230b0541..f97eeb239112 100644
--- a/pkgs/os-specific/linux/kernel/kernels-org.json
+++ b/pkgs/os-specific/linux/kernel/kernels-org.json
@@ -1,7 +1,7 @@
 {
     "testing": {
-        "version": "6.19-rc6",
-        "hash": "sha256:0cpdgpvs2j7i42196z65kdqr13cvr86f19is95919w73vjb47pd9",
+        "version": "6.19-rc7",
+        "hash": "sha256:03isv8zwasq8shq06wryyzii1zvf1kqzs310mvyqbq22iifm71f7",
         "lts": false
     },
     "6.1": {
