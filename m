From: "D7TUN6" <d7tun6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] papermc: add versions
Date: Thu, 09 Oct 2025 17:33:27 +0000
Message-ID: <450373.patch.520d5f68b270@nixpkgs.nixlore.dev>
In-Reply-To: <450373@nixpkgs.nixlore.dev>
References: <450373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450373/commits/520d5f68b270a4c4a5a42ccb776741481843a7ff
X-GitHub-Login: D7TUN6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/papermc/versions.json | 104 +++++++++++++++++++++++++++++++
 1 file changed, 104 insertions(+)

diff --git a/pkgs/games/papermc/versions.json b/pkgs/games/papermc/versions.json
index 9f9530e39f20..3da5e0e4b8fc 100644
--- a/pkgs/games/papermc/versions.json
+++ b/pkgs/games/papermc/versions.json
@@ -1,4 +1,100 @@
 {
+    "1.7.10": {
+        "hash": "sha256-M3cgeNkunbsCdgLaAWUk7ymvW0wS6t2sH+JGWwEQgYU=",
+        "version": "1.7.10-2025"
+    },
+    "1.8.8": {
+        "hash": "sha256-f/bSzsZx7w2Vs3I7XJKJARj7iC1zt/j6CizTHZfFX4Y=",
+        "version": "1.8.8-445"
+    },
+    "1.9.4": {
+        "hash": "sha256-FaWCHd6sxZZDLD+/JCYqLSZPVWBg7Nbxg4+wGrVimoE=",
+        "version": "1.9.4-775"
+    },
+    "1.10.2": {
+        "hash": "sha256-gzVNJKIrYmXnbAibPRelaKu0RsDM0SwkUvXhSEErFsI=",
+        "version": "1.10.2-918"
+    },
+    "1.11.2": {
+        "hash": "sha256-PQ9A7B+WMN/br6YmzCDCZtf7kPwiWD3BuZXn+/t2gw0=",
+        "version": "1.11.2-1106"
+    },
+    "1.12.2": {
+        "hash": "sha256-OiBBgH9JLc3DTrsySih0FJRuPgXsPfb9A/W199mvwhA=",
+        "version": "1.12.2-1620"
+    },
+    "1.13": {
+        "hash": "sha256-ANuC0hQkLJNFJm1E/40RqOhXoaAu33y1/MLR2XMoMSk=",
+        "version": "1.13-173"
+    },
+    "1.13.1": {
+        "hash": "sha256-ZjdAHYfQ9dtarukNcQP1LF4bqva21GQ6V5PnsCtXdcs=",
+        "version": "1.13.1-386"
+    },
+    "1.13.2": {
+        "hash": "sha256-Eego0FZat2oKDhgMBWNkqV3kSVjP1qavP5sdxwsD6c0=",
+        "version": "1.13.2-657"
+    },
+    "1.14": {
+        "hash": "sha256-M4vnf1I5xEz/P4D1wQe15hrEj7OTSLznJJMDIJIBByo=",
+        "version": "1.14-17"
+    },
+    "1.14.1": {
+        "hash": "sha256-K8+AF0hcxBs+ctqnKFpG8mqF0FW51ji8mgf3djIWitc=",
+        "version": "1.14.1-50"
+    },
+    "1.14.2": {
+        "hash": "sha256-EgNOV44BTrNp4pKfNyW9QJhYv5QSjkbR8obVvjbDyw4=",
+        "version": "1.14.2-107"
+    },
+    "1.14.3": {
+        "hash": "sha256-ttLYrGfWhRQWl6jOzZnEe69gSQAAfrDicP1uqGy7xUA=",
+        "version": "1.14.3-134"
+    },
+    "1.14.4": {
+        "hash": "sha256-vY7FzbIjcNN4FqbeJnmN89Kw1vnHyWyIykWhMD/qUOg=",
+        "version": "1.14.4-245"
+    },
+    "1.15": {
+        "hash": "sha256-i3JsDetsOiZdZ5o9OiwPjlJD+8bdz8r0LiQgnLH4KbQ=",
+        "version": "1.15-21"
+    },
+    "1.15.1": {
+        "hash": "sha256-IqehnzeNuO35LNulfZHO6n5PpkcLZ35rvlfo9+HZpN0=",
+        "version": "1.15.1-62"
+    },
+    "1.15.2": {
+        "hash": "sha256-vS3W8sxInPniu4AMtPttY+nSk5RdOsELCd2cYJj6nzQ=",
+        "version": "1.15.2-393"
+    },
+    "1.16.1": {
+        "hash": "sha256-kpVZuh38beKQThcon7PRrJXwq0jHVAz1uMLwVf6p1Zw=",
+        "version": "1.16.1-138"
+    },
+    "1.16.2": {
+        "hash": "sha256-5eEFF9qqm9bVSooNIthm4x2nwbR8ueQl/6rCNv3nXsk=",
+        "version": "1.16.2-189"
+    },
+    "1.16.3": {
+        "hash": "sha256-lAMD7l9bzAg3fjiOocHaoQnBrIxNGJ3GfeEQaFPy/CM=",
+        "version": "1.16.3-253"
+    },
+    "1.16.4": {
+        "hash": "sha256-ljJo7VZKx9LsB2Rj6SH/oJVwI19Ye70aTZGiPKQmS2Y=",
+        "version": "1.16.4-416"
+    },
+    "1.16.5": {
+        "hash": "sha256-5n2khR0IzeN4qyuJvliEkjjDAzUe0kghgamcLCtIknY=",
+        "version": "1.16.5-794"
+    },
+    "1.17": {
+        "hash": "sha256-dgqTuUpY1hm9ZH1xr4RohhfQRE0itxZQC8azQ4WNyHE=",
+        "version": "1.17-79"
+    },
+    "1.17.1": {
+        "hash": "sha256-bMHuL5QlPOELU3Tthf/8c1qX2PG2TbKTaD36JN08wF8=",
+        "version": "1.17.1-411"
+    },
     "1.18": {
         "hash": "sha256-PJlfINrk5OIdVVT6yVegqKXIW9W/NJFfrEtPFuDvEBs=",
         "version": "1.18-66"
@@ -86,5 +182,13 @@
     "1.21.8": {
         "hash": "sha256-jefFLDsCQDUD0W+sWAA/Hv733XoCVnhoQ5J/qS7lfx4=",
         "version": "1.21.8-60"
+    },
+    "1.21.9": {
+        "hash": "sha256-rsAC53x1ZuSUlP3wVDC5YHj/0ddDDmUtTzOP75UeehA=",
+        "version": "1.21.9-59"
+    },
+    "1.21.10": {
+        "hash": "sha256-I/ZWDRfihRScDkhleeP8yCCNzBcaWcTQIQV6kGNTRzI=",
+        "version": "1.21.10-64"
     }
 }
