From: "Damien Urruty" <damien.urruty@sonarsource.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonarqube-cli: update maintainers
Date: Tue, 24 Nov 2026 15:19:19 +0000
Message-ID: <592618.patch.ca7ee4474afd@nixpkgs.nixlore.dev>
In-Reply-To: <592618@nixpkgs.nixlore.dev>
References: <592618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592618/commits/ca7ee4474afd05223bcdfe68482092e0cd415e32
X-GitHub-Login: damien-urruty-sonarsource
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor Grok 4.7
---
 maintainers/maintainer-list.nix           | 60 +++++++++++++++++++++++
 pkgs/by-name/so/sonarqube-cli/package.nix | 12 ++++-
 2 files changed, 70 insertions(+), 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0b598019aeee..1c6052b31bf7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5172,6 +5172,12 @@
     name = "ChaosAttractor";
     keys = [ { fingerprint = "A137 4415 DB7C 6439 10EA  5BF1 0FEE 4E47 5940 E125"; } ];
   };
+  charafsalmi = {
+    email = "charaf.salmi@sonarsource.com";
+    github = "charafsalmi";
+    githubId = 278809;
+    name = "Charaf Salmi";
+  };
   charain = {
     email = "charain_li@outlook.com";
     github = "chai-yuan";
@@ -6474,6 +6480,12 @@
     githubId = 75175586;
     name = "Douglas Damiano";
   };
+  damien-urruty-sonarsource = {
+    email = "damien.urruty@sonarsource.com";
+    github = "damien-urruty-sonarsource";
+    githubId = 64742703;
+    name = "Damien Urruty";
+  };
   DamienCassou = {
     email = "damien@cassou.me";
     github = "DamienCassou";
@@ -10549,6 +10561,12 @@
     githubId = 1176131;
     name = "George Whewell";
   };
+  georgii-borovinskikh-sonarsource = {
+    email = "georgii.borovinskikh@sonarsource.com";
+    github = "georgii-borovinskikh-sonarsource";
+    githubId = 117642191;
+    name = "Georgii Borovinskikh";
+  };
   georgyo = {
     email = "george@shamm.as";
     github = "georgyo";
@@ -15607,6 +15625,12 @@
     githubId = 451835;
     name = "Kirill Elagin";
   };
+  kirill-knize-sonarsource = {
+    email = "kirill.knize@sonarsource.com";
+    github = "kirill-knize-sonarsource";
+    githubId = 62898885;
+    name = "Kirill Knize";
+  };
   kirillrdy = {
     email = "kirillrdy@gmail.com";
     github = "kirillrdy";
@@ -16109,6 +16133,12 @@
     name = "Kristoffer Longva Eriksen";
     matrix = "@krisleri:pvv.ntnu.no";
   };
+  Krosovok = {
+    email = "viacheslav.tsuvariev@sonarsource.com";
+    github = "Krosovok";
+    githubId = 17496080;
+    name = "Viacheslav Tsuvariev";
+  };
   krostar = {
     email = "alexis.destrez@pm.me";
     github = "krostar";
@@ -22060,6 +22090,12 @@
     githubId = 13149442;
     name = "Nico Pulido-Mateo";
   };
+  nquinquenel = {
+    email = "nicolas.quinquenel@sonarsource.com";
+    github = "nquinquenel";
+    githubId = 14952624;
+    name = "Nicolas QUINQUENEL";
+  };
   nrabulinski = {
     email = "1337-nix@nrab.lol";
     matrix = "@niko:nrab.lol";
@@ -28188,6 +28224,12 @@
     github = "sophiebsw";
     githubId = 4594464;
   };
+  sophio-japharidze-sonarsource = {
+    email = "sophio.japharidze@sonarsource.com";
+    github = "sophio-japharidze-sonarsource";
+    githubId = 104207951;
+    name = "Sophio Japharidze";
+  };
   sophronesis = {
     email = "oleksandr.buzynnyi@gmail.com";
     github = "sophronesis";
@@ -30440,6 +30482,12 @@
     name = "Tomodachi94";
     keys = [ { fingerprint = "B208 D6E5 B8ED F47D 5687  627B 2E27 5F21 C4D5 54A3"; } ];
   };
+  tomshafir-sonarsource = {
+    email = "tom.shafir@sonarsource.com";
+    github = "tomshafir-sonarsource";
+    githubId = 274245499;
+    name = "Tom Spirer Shafir";
+  };
   tomsmeets = {
     email = "tom.tsmeets@gmail.com";
     github = "TomSmeets";
@@ -30690,6 +30738,12 @@
     githubId = 1759360;
     name = "Thea Heinen";
   };
+  tsiaraskon-sonar = {
+    email = "konstantinos.tsiaras@sonarsource.com";
+    github = "tsiaraskon-sonar";
+    githubId = 326433106;
+    name = "Konstantinos Tsiaras";
+  };
   tsowell = {
     email = "tom@ldtlb.com";
     github = "tsowell";
@@ -31588,6 +31642,12 @@
     githubId = 59031302;
     name = "vmfunc";
   };
+  vnaskos-sonar = {
+    email = "vasileios.naskos@sonarsource.com";
+    github = "vnaskos-sonar";
+    githubId = 168648790;
+    name = "Vasileios Naskos";
+  };
   vncsb = {
     email = "viniciusbernardino1@hotmail.com";
     github = "vncsb";
diff --git a/pkgs/by-name/so/sonarqube-cli/package.nix b/pkgs/by-name/so/sonarqube-cli/package.nix
index b798bfb460b1..dd490531a5ad 100644
--- a/pkgs/by-name/so/sonarqube-cli/package.nix
+++ b/pkgs/by-name/so/sonarqube-cli/package.nix
@@ -100,8 +100,16 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.unfree;
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
     maintainers = with lib.maintainers; [
-      kmjayadeep
-      jayadeep-km-sonarsource
+      charafsalmi
+      damien-urruty-sonarsource
+      georgii-borovinskikh-sonarsource
+      kirill-knize-sonarsource
+      Krosovok
+      nquinquenel
+      sophio-japharidze-sonarsource
+      tomshafir-sonarsource
+      tsiaraskon-sonar
+      vnaskos-sonar
     ];
     mainProgram = "sonar";
     platforms = [
