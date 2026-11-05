From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kdePackages: Gear 26.08.2 -> 26.08.3
Date: Thu, 05 Nov 2026 16:25:36 +0000
Message-ID: <583676.patch.9d915119e7de@nixpkgs.nixlore.dev>
In-Reply-To: <583676@nixpkgs.nixlore.dev>
References: <583676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583676/commits/9d915119e7de1ce08251bd7f89326d2cc6963530
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/generated/sources/gear.json | 1512 +++++++++++++-------------
 1 file changed, 756 insertions(+), 756 deletions(-)

diff --git a/pkgs/kde/generated/sources/gear.json b/pkgs/kde/generated/sources/gear.json
index d84b8ab1713f..9406cdb70b25 100644
--- a/pkgs/kde/generated/sources/gear.json
+++ b/pkgs/kde/generated/sources/gear.json
@@ -1,1262 +1,1262 @@
 {
   "accessibility-inspector": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/accessibility-inspector-26.08.2.tar.xz",
-    "hash": "sha256-CoY9hwuD1u5Lzecigs0iZDnWMjCeB/GDsGdDYyNtZyY="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/accessibility-inspector-26.08.3.tar.xz",
+    "hash": "sha256-YnXrQGuSuzwRAO5+ANumZsO3OlGlNTIZ8zeiHwoUV2o="
   },
   "akonadi": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/akonadi-26.08.2.tar.xz",
-    "hash": "sha256-hXRoFxYRUqPIh8MsqrryFjOWeW8q2Pw6xjjiyR9LD70="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/akonadi-26.08.3.tar.xz",
+    "hash": "sha256-BOn3PxDuL9xPdKkSkq04n0g718S8fl8le3XfOoq7AqM="
   },
   "akonadi-calendar": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/akonadi-calendar-26.08.2.tar.xz",
-    "hash": "sha256-7+DAlJCKT+vpOf9clvsZHPJR04ITFBCLXrz91IjANGs="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/akonadi-calendar-26.08.3.tar.xz",
+    "hash": "sha256-xNY5s34PrfUdKrl2Erv6GJn9tIEKJMDJ69nVs17JLQw="
   },
   "akonadi-calendar-tools": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/akonadi-calendar-tools-26.08.2.tar.xz",
-    "hash": "sha256-9QC1uf6dNKP9A/fpwqnNmTD51nzmazGCaCbeUI4lAdw="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/akonadi-calendar-tools-26.08.3.tar.xz",
+    "hash": "sha256-DUDBKYjYYz+VaobCL439KYBnZXY4CVHWSdfp1+viaKg="
   },
   "akonadi-contacts": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/akonadi-contacts-26.08.2.tar.xz",
-    "hash": "sha256-GOWuV5b7oLzJ4Zax5K/FLXBNoGfUVnrsmwAT4C8/yw8="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/akonadi-contacts-26.08.3.tar.xz",
+    "hash": "sha256-3r47Si2N8ApC80Btll4u3sjfNFGYEDSYTyI3Jf0LmWM="
   },
   "akonadi-import-wizard": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/akonadi-import-wizard-26.08.2.tar.xz",
-    "hash": "sha256-m8Wd5P8Atkht7SGlK5bTNBKK17KDJm2oG+I9qeveU70="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/akonadi-import-wizard-26.08.3.tar.xz",
+    "hash": "sha256-4bce9d5fKbMX0SndHD4/pFOGcmBQvy1GrgPNUrIBoDw="
   },
   "akonadi-mime": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/akonadi-mime-26.08.2.tar.xz",
-    "hash": "sha256-HyYMCZsB/17vy6PJ1wa37OF7JRpXGa+kPY9Aze8NqvU="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/akonadi-mime-26.08.3.tar.xz",
+    "hash": "sha256-mD8JhFdL/bMYHwFfA1j6IEpE3wLE06v+A5Dv+IhwDEs="
   },
   "akonadi-search": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/akonadi-search-26.08.2.tar.xz",
-    "hash": "sha256-dQjeNWBvMb2c+igEo2hvIy5Qchz3rSBmA738K4vEjco="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/akonadi-search-26.08.3.tar.xz",
+    "hash": "sha256-GDE72uWOmjm2XaiICbp4JgBy+vEYzh48ZzlmrNv3QQE="
   },
   "akonadiconsole": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/akonadiconsole-26.08.2.tar.xz",
-    "hash": "sha256-LR/pV1ixh4Rg6RtgvGUmdIbbMI5SGZqQ9g71RwMhCUk="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/akonadiconsole-26.08.3.tar.xz",
+    "hash": "sha256-lDMegC67Tcolg1ROF/5QbKhnS3SGHbW0stcYkA6o/EA="
   },
   "akregator": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/akregator-26.08.2.tar.xz",
-    "hash": "sha256-2BnfjkU+RRZ+2Qw7+ZBzAX8yX3koMrl86d9URfhE3u0="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/akregator-26.08.3.tar.xz",
+    "hash": "sha256-RPoZWePcjnLPAtiCScbU7hpq5jBemSHqGSNwA8Kcvc0="
   },
   "alligator": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/alligator-26.08.2.tar.xz",
-    "hash": "sha256-9ACXvMbYqziMCpKHxAyIYhSk7GSNr3g+lV0Hnzq8e1M="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/alligator-26.08.3.tar.xz",
+    "hash": "sha256-qL3Saa2WIPMQfA2yuoBG/LDXvw9SUBplg/TmD1i46Vo="
   },
   "analitza": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/analitza-26.08.2.tar.xz",
-    "hash": "sha256-+W1OzMIFfXD6VdpoKUKOKimO6+hZJi3qKiaMRMz6owk="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/analitza-26.08.3.tar.xz",
+    "hash": "sha256-vm2z7bV9oATwJkY19KxGUsdKBa0vJ77ivyj9ynqSJA8="
   },
   "angelfish": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/angelfish-26.08.2.tar.xz",
-    "hash": "sha256-C6gSckFIIApzjgY5iUZ0EggihfCMkxeCiMxEemxkAno="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/angelfish-26.08.3.tar.xz",
+    "hash": "sha256-l6k32HEKKhXmO71/UzL8KjaC9jHDWRe0r5/tPWkZ5/Q="
   },
   "arianna": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/arianna-26.08.2.tar.xz",
-    "hash": "sha256-jkvbmaH7DLD/7UDTcH2JuzM6ZOeBu805zomhXPY9p4U="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/arianna-26.08.3.tar.xz",
+    "hash": "sha256-kTzQT7+xHFSPEYoX1lDAMW7ddtmJNR8DIKDzv57VOAY="
   },
   "ark": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/ark-26.08.2.tar.xz",
-    "hash": "sha256-7x5sR/sX5XJxkX9x1yzQk+7nyIvN9nl1OVhJja5tQ6A="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/ark-26.08.3.tar.xz",
+    "hash": "sha256-lwY/T3FM63bOArntgGwxdyFrOjn23dBZgNLbs/jHyno="
   },
   "artikulate": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/artikulate-26.08.2.tar.xz",
-    "hash": "sha256-1Q1D8f+QEbhsraPYgxYTACNpFWLdckjzC1TGLAfreY8="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/artikulate-26.08.3.tar.xz",
+    "hash": "sha256-ARgw/wnmceYVw1d/7b9CdVSYXNxSbgC2yS3gR1fQqoI="
   },
   "audex": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/audex-26.08.2.tar.xz",
-    "hash": "sha256-YZECCfw4ESsAcigJvOujSw+BYhBqICjOKxZ/5m4OvUU="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/audex-26.08.3.tar.xz",
+    "hash": "sha256-W63LYmIbJgm1tXhu3H2whzHONCtP6qn8/LQkTLmzTPM="
   },
   "audiocd-kio": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/audiocd-kio-26.08.2.tar.xz",
-    "hash": "sha256-+TboE+qlUVojZbEPYjhhMin2oX+hCoZtfKINT5XAd4w="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/audiocd-kio-26.08.3.tar.xz",
+    "hash": "sha256-vYJW1EgwsKeOsi5S8pX84TExgIzJ8fOkTO1BsLvOopg="
   },
   "audiotube": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/audiotube-26.08.2.tar.xz",
-    "hash": "sha256-RtRq9RQn9toM68IX7CIZFh3W+dig2PJSSPMlfuFNT/c="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/audiotube-26.08.3.tar.xz",
+    "hash": "sha256-awJ8Wv8kv2rg1SeBjX9Y/sVGOdPESCyHKjqkw+QAEgU="
   },
   "baloo-widgets": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/baloo-widgets-26.08.2.tar.xz",
-    "hash": "sha256-RF79ao6ar80qht1H7MVFnDkFQwO6ZQyJiJPN6NsvW/Y="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/baloo-widgets-26.08.3.tar.xz",
+    "hash": "sha256-cnTarizPrGT3l1JEPueX2A5VDzO+q+vV7ZO8yYmlb1M="
   },
   "blinken": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/blinken-26.08.2.tar.xz",
-    "hash": "sha256-SZjk9iWu/uFJjFV4fhjZDgh78rmPjBWRaE7/sZSllvw="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/blinken-26.08.3.tar.xz",
+    "hash": "sha256-3YvHH4w2/5/W1F377E7B+dC6FcPdhjvpQz+mcWn93is="
   },
   "bomber": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/bomber-26.08.2.tar.xz",
-    "hash": "sha256-2QJSX8rhU8Jho0uIRuCnsV/Fidimo8h4dmCTDaT/fP4="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/bomber-26.08.3.tar.xz",
+    "hash": "sha256-JM/VnFxzNfU8qw0Y1iKWdR6+bpIp0yrtJzYDGM2DWCE="
   },
   "bovo": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/bovo-26.08.2.tar.xz",
-    "hash": "sha256-Q3BP9uEZmy/sHGphHLTCc6obrPUWKruJG+gcq95Vo4U="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/bovo-26.08.3.tar.xz",
+    "hash": "sha256-sh/NPTVTNqxx4aqL41B0IeSDIW94O+ZqyzkoxfcrHag="
   },
   "calendarsupport": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/calendarsupport-26.08.2.tar.xz",
-    "hash": "sha256-LFm8fp/Xg0FF3gpfPdj32/SmJE1fKG4O32jMSG5kLxQ="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/calendarsupport-26.08.3.tar.xz",
+    "hash": "sha256-p9gR8UyEoac2zf59vZwYoUzUpExKjPz3L/hN+7R2cG8="
   },
   "calindori": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/calindori-26.08.2.tar.xz",
-    "hash": "sha256-PLmbux7Qt4+zpqiZrXPHzE1HCo7W5MgHTIMCtV+wRY8="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/calindori-26.08.3.tar.xz",
+    "hash": "sha256-oFEyNZ/Mkc7lkrtBUh/lGoWdkHqsua29YMbKBJchTKs="
   },
   "calligra": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/calligra-26.08.2.tar.xz",
-    "hash": "sha256-9LnBH1lXeY+s5s8pg0aV12UGxeKASeIavLYohM6cyWw="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/calligra-26.08.3.tar.xz",
+    "hash": "sha256-QziidyLSO+f5bLDLb7wP1SNRBZfL8oiXtH7PqB6USrQ="
   },
   "cantor": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/cantor-26.08.2.tar.xz",
-    "hash": "sha256-u1YzYXXpCHApDnQy81BJrFBWOk27uRAu/naWr4B7Q3c="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/cantor-26.08.3.tar.xz",
+    "hash": "sha256-lP7fUjMnu/yc9Y0SjP0FAyAfRJxD95RavW5YMFxoANk="
   },
   "colord-kde": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/colord-kde-26.08.2.tar.xz",
-    "hash": "sha256-s6EvG6uILZqghXiJuTF43SwrRdMfmwaQE7TUGy3D3Nk="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/colord-kde-26.08.3.tar.xz",
+    "hash": "sha256-Pnj/rHndNmnOnwrJLXFmWSf9T6NUPNFcpUVa6gzHWVg="
   },
   "dolphin": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/dolphin-26.08.2.tar.xz",
-    "hash": "sha256-i7G9/KsZ3WLXYlJw/GzDyBFFYA1nsFmfyf6J1xHMZzA="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/dolphin-26.08.3.tar.xz",
+    "hash": "sha256-jXOFG6Vh+Buaonu6UxV6WdnuqlSP2C8MnCFntafEpl0="
   },
   "dolphin-plugins": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/dolphin-plugins-26.08.2.tar.xz",
-    "hash": "sha256-6akhUjyxffedsnyB1sMdCL4feL2Tfck5TZqv0so6EUM="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/dolphin-plugins-26.08.3.tar.xz",
+    "hash": "sha256-MOiBuBr8dcH4MU/afr/TscenzcclRToqcV7XkHSyAoo="
   },
   "dragon": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/dragon-26.08.2.tar.xz",
-    "hash": "sha256-4FENZcWQAvX/XO7TVAsIKVK7Zb7hSQoG5o4k+w0QeUE="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/dragon-26.08.3.tar.xz",
+    "hash": "sha256-tA9BnIrF0Wo2w5ABtHewqI0Z7xq9DCZxtH3GTYRqluM="
   },
   "elisa": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/elisa-26.08.2.tar.xz",
-    "hash": "sha256-QyMxqEreaP1RmXTJHr14m/VnC5viTprMi13vMUCzCxw="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/elisa-26.08.3.tar.xz",
+    "hash": "sha256-HxrQz/zzoRZDufB9bsTx+qAGcEUlKnWlRBFrdOuNWAQ="
   },
   "eventviews": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/eventviews-26.08.2.tar.xz",
-    "hash": "sha256-4cTpQ/Lny95VY5uzKCLfgDd/nTz/1fahxhjdkbt3EXo="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/eventviews-26.08.3.tar.xz",
+    "hash": "sha256-sxitWeT3hPYviaSwrNKfm74MTuAK+0OypaDQwHCXD6c="
   },
   "falkon": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/falkon-26.08.2.tar.xz",
-    "hash": "sha256-9Z7QtvsSruWj7TEOSJEEuBXjWhkni9foD5xe9ERhbwc="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/falkon-26.08.3.tar.xz",
+    "hash": "sha256-qy3rnH3L/eJ2mrZ1ZTeKJg/6CB31+9Xl99OdUAwlHBE="
   },
   "ffmpegthumbs": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/ffmpegthumbs-26.08.2.tar.xz",
-    "hash": "sha256-azkEEoI0HVg+qpCxiStGrHDHCyTy/dnngsUJO6m6wDw="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/ffmpegthumbs-26.08.3.tar.xz",
+    "hash": "sha256-5VptsMRYJkimkS+y7rvVqMxg5u9QqQ2sA8defmnrY0c="
   },
   "filelight": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/filelight-26.08.2.tar.xz",
-    "hash": "sha256-yAJSG+9s3OUTqVw8R7algdC/Xfs8hSux0s0NfC5plRs="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/filelight-26.08.3.tar.xz",
+    "hash": "sha256-qvb50cyR5As3SY2h3uI4/S3Qt/QwStjqmjVPh2D970Q="
   },
   "francis": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/francis-26.08.2.tar.xz",
-    "hash": "sha256-/FBMLHoqvCr1fiL2YwLs1RXSxAQlx6xg2u9LUKQt5QI="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/francis-26.08.3.tar.xz",
+    "hash": "sha256-gzW3cd9tDk5U9b9tClPs/+isrdHSU5KAlW4dsQKl+nU="
   },
   "ghostwriter": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/ghostwriter-26.08.2.tar.xz",
-    "hash": "sha256-A61dYEIFvGoz9tzQzEweBOfEpOC6iO8xaeKq+XHSFwA="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/ghostwriter-26.08.3.tar.xz",
+    "hash": "sha256-y+OUKqd8O+K6ad59hHAlWNN3ZJVnMED5W5nDyzOHJAs="
   },
   "granatier": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/granatier-26.08.2.tar.xz",
-    "hash": "sha256-InLB1knKrycax0kOyEnYMwHjxG4nUfeBZbhS29rL2sg="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/granatier-26.08.3.tar.xz",
+    "hash": "sha256-KH1ouJVFjBd0hSojtkp4aqSerECRrqoqbXxrFUYO9kI="
   },
   "grantlee-editor": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/grantlee-editor-26.08.2.tar.xz",
-    "hash": "sha256-2tuKEifOejARm0Jqgvug6rGM8I7qHsIMCdwQX/2DDsw="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/grantlee-editor-26.08.3.tar.xz",
+    "hash": "sha256-9nOXfFQBz93ulZADa2QlTEnpZLvxE2rU3YXnUrgnusM="
   },
   "grantleetheme": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/grantleetheme-26.08.2.tar.xz",
-    "hash": "sha256-8dsYLUIb7KdsMpytAWzR8ETUCHM4FBYV1kavhfxjRjQ="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/grantleetheme-26.08.3.tar.xz",
+    "hash": "sha256-F9UPgApR+HZx2PIfz00nVAE3L5GKIO3ZDsrTC1Vyuko="
   },
   "gwenview": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/gwenview-26.08.2.tar.xz",
-    "hash": "sha256-vG65YZba61h541Ubg05l4pZAnSJSgE7ib+3Ls3aCanI="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/gwenview-26.08.3.tar.xz",
+    "hash": "sha256-FM2QfIKQ5JRQ4uJt2JSFTq7Tp9XcODx0SrfMRyjqK+4="
   },
   "incidenceeditor": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/incidenceeditor-26.08.2.tar.xz",
-    "hash": "sha256-ct2mZmiBHmEt07Y7BHEw5KwkLZjzyCYqe4EPE8VhLHg="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/incidenceeditor-26.08.3.tar.xz",
+    "hash": "sha256-kxUXpD5vkIuq/GdQLtY95soz6ecx1axJexAZvkiTzpM="
   },
   "isoimagewriter": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/isoimagewriter-26.08.2.tar.xz",
-    "hash": "sha256-jMWo3xSbMulHOmo9Q1WEDXf9gCENfpCumDKcW+nJ+VQ="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/isoimagewriter-26.08.3.tar.xz",
+    "hash": "sha256-do+6QkeAoyFZDJPVmQSFec+koj9cATE7MRFlEuzn1Gw="
   },
   "itinerary": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/itinerary-26.08.2.tar.xz",
-    "hash": "sha256-OnVi7ykL7Yi4cgiqVIXxD3eIXwltl2wJoXRfgA4Felc="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/itinerary-26.08.3.tar.xz",
+    "hash": "sha256-PnoEsDn5N7OOcfrg66b+V0/ihUZSI2qTPuOMhxlqfMA="
   },
   "juk": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/juk-26.08.2.tar.xz",
-    "hash": "sha256-qWZQc5tRkubXZ+4Nq1WCV9LQpZVD5rKctOzrnZJO64o="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/juk-26.08.3.tar.xz",
+    "hash": "sha256-vL061d2WH2352xaZkFqFtmfn+BVoNf6WEbMQQ9lPOdg="
   },
   "k3b": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/k3b-26.08.2.tar.xz",
-    "hash": "sha256-BLuS3pMziM3+F8jTi9GSJWxrhowfoW0eZnlAXqb9Ou0="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/k3b-26.08.3.tar.xz",
+    "hash": "sha256-pybJkiHx2gLqR7vmOigvtRDKmW60SUYdS57N++ae2PU="
   },
   "kaccounts-integration": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kaccounts-integration-26.08.2.tar.xz",
-    "hash": "sha256-HYsR+wEVH0pEyuUXuyGxB0DBMIVrmatCzv1y1JRdYso="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kaccounts-integration-26.08.3.tar.xz",
+    "hash": "sha256-eyScsCuGemvwsJst3qHndOeDtndwr13nczqiGQ5WpoA="
   },
   "kaccounts-providers": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kaccounts-providers-26.08.2.tar.xz",
-    "hash": "sha256-NW6Ou9Z5Oi9iMfUmJ31dOQuJeniMvgni5OXPNSvw0M4="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kaccounts-providers-26.08.3.tar.xz",
+    "hash": "sha256-vsZP2fkJiWmxITavRMC5s6mDz7oQpf0loDW46aCcdDs="
   },
   "kaddressbook": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kaddressbook-26.08.2.tar.xz",
-    "hash": "sha256-jVk600RHHMmnsNPvnXpX1SmXRcWt7dBna53HDT5DI3Y="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kaddressbook-26.08.3.tar.xz",
+    "hash": "sha256-ydALitG1//TNUdgrheFpRH9oGx2PUuw07IVzDNyEMis="
   },
   "kajongg": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kajongg-26.08.2.tar.xz",
-    "hash": "sha256-gUk+wwT/GcGJ/IEbH+zYjnSXhMHJAuYVhWUDfJ+Mz+0="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kajongg-26.08.3.tar.xz",
+    "hash": "sha256-UhPazmO0mjaIxcOSrBMAByFQmbK4nSgODaLYHM2B8Ic="
   },
   "kalarm": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kalarm-26.08.2.tar.xz",
-    "hash": "sha256-uLaM9MIJA63s2s+GffD+PFOFk/ygUGo3Gf59JJ3ZF8Q="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kalarm-26.08.3.tar.xz",
+    "hash": "sha256-xNiyMU0mDGfs/93uMFrQ11LqlXSgPOHkOPw4DUODp2Q="
   },
   "kalgebra": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kalgebra-26.08.2.tar.xz",
-    "hash": "sha256-vmyFUiApHTuFC/AwLxkoMIE1hxiJZ5T7HeGM1Wu2a10="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kalgebra-26.08.3.tar.xz",
+    "hash": "sha256-f4tzrFmOeE3QU6qrQ1jbBWDVwwFI4j8/xoTH6HELw3Y="
   },
   "kalk": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kalk-26.08.2.tar.xz",
-    "hash": "sha256-uwBizZ1VDVt38QBg5zmk/nDH1D9e9UygfwqT93oizhE="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kalk-26.08.3.tar.xz",
+    "hash": "sha256-eUtwbmZdqYnVclkp34BRhwczqqzFi8C/F0qmCgI/npc="
   },
   "kalm": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kalm-26.08.2.tar.xz",
-    "hash": "sha256-rspSqo5cCU3yIt0prCt2cRMXtfSnJKclX3sfUaPFeZ0="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kalm-26.08.3.tar.xz",
+    "hash": "sha256-DODScogVfm4ao2ya4rBeQnERpyMMxaZHJtXR+K1ZvrA="
   },
   "kalzium": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kalzium-26.08.2.tar.xz",
-    "hash": "sha256-zByzfvJ+jivD4R61EmC4fgXPDcN3VM+Yssu1ntB+Za8="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kalzium-26.08.3.tar.xz",
+    "hash": "sha256-csJIQqhAwQEn+yMeuBe8r36sRxird/zWj4MEmnozkYs="
   },
   "kamera": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kamera-26.08.2.tar.xz",
-    "hash": "sha256-Wwqnbs4tiUkXBPdpQDNSo9jeJpnIWoP5QQaRA+5evgI="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kamera-26.08.3.tar.xz",
+    "hash": "sha256-HqLsrtBE921clDs3ufvYdKCn5398nZgsQJ9arx2tUc0="
   },
   "kamoso": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kamoso-26.08.2.tar.xz",
-    "hash": "sha256-wm59AL0V7tuqJSaUz5yZHXmVv9Ld0sOanPGb5zpt7R8="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kamoso-26.08.3.tar.xz",
+    "hash": "sha256-YkGHSS3Uyh+uF9XkhoGzs607qxvpKgEM0s90s4b45ek="
   },
   "kanagram": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kanagram-26.08.2.tar.xz",
-    "hash": "sha256-PT1FM8BmjAudG/IvHRDNFy1u9+C4P5bG3POh/BKfi9o="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kanagram-26.08.3.tar.xz",
+    "hash": "sha256-VmWoWOtRfwvNKXblHpEAVSxdUHu7vMTQ9jDiGAETOyA="
   },
   "kapman": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kapman-26.08.2.tar.xz",
-    "hash": "sha256-u8ZEjnugyEH6rhhoLqB8Dyxo6nDrSMSxiLWBoONvQ0o="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kapman-26.08.3.tar.xz",
+    "hash": "sha256-3XpFz5B3mwXyJkgbXEktwyXeMYb7fbikwE19LVCfWPU="
   },
   "kapptemplate": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kapptemplate-26.08.2.tar.xz",
-    "hash": "sha256-H6BYCIY9+XaClZKA63s7xSVQmaEOFQfmbb7VCoPzBSE="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kapptemplate-26.08.3.tar.xz",
+    "hash": "sha256-LLKbE/W4cWs1WQVI0VpleM5vtaw9y8PYYe3hzDOj8gU="
   },
   "kasts": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kasts-26.08.2.tar.xz",
-    "hash": "sha256-Znw7+8z6Yqasdhrhfw7mF/D450gD4TSTEGeUDRonjaE="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kasts-26.08.3.tar.xz",
+    "hash": "sha256-sMza2qePWiULPKjCV5huYYsSOotqSJ7CUm3KfciEV/s="
   },
   "kate": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kate-26.08.2.tar.xz",
-    "hash": "sha256-b60IAyNiMA2N5kbG1F8R2scsnHxt/qImHIRKQqF6hlI="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kate-26.08.3.tar.xz",
+    "hash": "sha256-6Smtndiu67nGJp295SO4Cnru24U4Vesybij8P55tccI="
   },
   "katomic": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/katomic-26.08.2.tar.xz",
-    "hash": "sha256-0L5bXz7/cJj4N7kA7h++ppbW1Q30AYgvdthJUE/GJLY="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/katomic-26.08.3.tar.xz",
+    "hash": "sha256-iDg5YVJhIf0aU1SPJT/z6ax1nRioraElkM8RMEbh2LU="
   },
   "kbackup": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kbackup-26.08.2.tar.xz",
-    "hash": "sha256-sHC0VZje/612Lu5gqwd2zRCxHHKRmVo4mWXIq0forc0="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kbackup-26.08.3.tar.xz",
+    "hash": "sha256-rRlH0UUWPzI6W+Jej7XVmZpJSrEK3ofdyasOVI+9sEE="
   },
   "kblackbox": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kblackbox-26.08.2.tar.xz",
-    "hash": "sha256-cuq4y39QWGGTv9Op+BBFC9dw1diU6GfhgaqGqIlpqiE="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kblackbox-26.08.3.tar.xz",
+    "hash": "sha256-GqBf6GxeAGaP1Dkx40BIZ59R2u4nOojkzsFN2ptFUhM="
   },
   "kblocks": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kblocks-26.08.2.tar.xz",
-    "hash": "sha256-FPB3DCqZVdlit9Wn8TR+fzPCaUxh0/STGvepTnn3io8="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kblocks-26.08.3.tar.xz",
+    "hash": "sha256-ygIxiOgu2BNwub/C9k6UQKt/r9k9wLjGTXRKto2M7Ts="
   },
   "kbounce": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kbounce-26.08.2.tar.xz",
-    "hash": "sha256-CaemqqViRHXacGpN4NUWL5oF3xS5cXMOA/Tm/OiUJN8="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kbounce-26.08.3.tar.xz",
+    "hash": "sha256-wciijHLnQzRbiriOshnT3UpPSAGFophoDbK5sqSvyzw="
   },
   "kbreakout": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kbreakout-26.08.2.tar.xz",
-    "hash": "sha256-Q0t4pksGR4PVhvgDr2I1JRloHMC3Dx632EgGqOaJwfM="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kbreakout-26.08.3.tar.xz",
+    "hash": "sha256-Ex4puzTaHeZJRR2XAt+kCRx1nJ4yC0Y11L4Z6f4H344="
   },
   "kbruch": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kbruch-26.08.2.tar.xz",
-    "hash": "sha256-P/pWZ00TQ2QUxKUJe2Hr49rv2QGblx1HoCujzzZ9+h8="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kbruch-26.08.3.tar.xz",
+    "hash": "sha256-MIwKMNGGkG71nurtJ+ThqVp+YnDPPiiJoQxdGpkFIeM="
   },
   "kcachegrind": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kcachegrind-26.08.2.tar.xz",
-    "hash": "sha256-ZBqAn3ulqXY3ggIitsf8Y517xdShA2xpxIhoI+2wZwo="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kcachegrind-26.08.3.tar.xz",
+    "hash": "sha256-5ALjhN/7z5/uWDcW72uaeIvkQhmI/unMjaGxeLmWKjc="
   },
   "kcalc": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kcalc-26.08.2.tar.xz",
-    "hash": "sha256-3ph+jHu9Jh6FirQACJ0zPmXFVY/K04QhSzCXRG/5Jfo="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kcalc-26.08.3.tar.xz",
+    "hash": "sha256-I0gXwhgX1gTaeOIEvQQAJ6fa05C9Z+zTjNgZE19tdzY="
   },
   "kcalutils": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kcalutils-26.08.2.tar.xz",
-    "hash": "sha256-XlyocmeGfyA6X/2HyI4auXiEtm+B/05s6NDWwIegxFA="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kcalutils-26.08.3.tar.xz",
+    "hash": "sha256-qh+IDafA69wkcIypTVkwNIpwnGJB8O0rMeLat7c+gj0="
   },
   "kcharselect": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kcharselect-26.08.2.tar.xz",
-    "hash": "sha256-zlApmhEfim40alLL9l13yQ2ZH7lMUhmhnTOeF6az+ps="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kcharselect-26.08.3.tar.xz",
+    "hash": "sha256-tylcKGlQf1vnm5iENFM6OQ8RCheUOAxjiHYSvL1Qpuk="
   },
   "kclock": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kclock-26.08.2.tar.xz",
-    "hash": "sha256-hxGKNvqjwk2+yFdpVE0W9zo1/tZe8q/hFge6ZCfYEHw="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kclock-26.08.3.tar.xz",
+    "hash": "sha256-w9FuexBbwl+NJ3xobb/ycsdWs2Oo2lDVVeiV+A0YLCs="
   },
   "kcolorchooser": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kcolorchooser-26.08.2.tar.xz",
-    "hash": "sha256-29IewSoiDE87w9353DUTs44g8eyl2SlhpjXMf++C2s4="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kcolorchooser-26.08.3.tar.xz",
+    "hash": "sha256-I7W0pqCBy3dWMQWaey6in+1mk1TJcKKNtiVtBrhKapA="
   },
   "kcron": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kcron-26.08.2.tar.xz",
-    "hash": "sha256-MTdRiqpxCkb/CXTx8gYIS53eYI8+vJ8/SMBq1HjTDes="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kcron-26.08.3.tar.xz",
+    "hash": "sha256-DOepuNzGJQOt3PkYbiE8CZ1F77oSDXqQnftEThxxmug="
   },
   "kde-dev-scripts": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kde-dev-scripts-26.08.2.tar.xz",
-    "hash": "sha256-WjfKCF2UMJ0GPigzyrGMcRUUEnerTIjK3qBc5SJO4Dg="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kde-dev-scripts-26.08.3.tar.xz",
+    "hash": "sha256-YSVdy1kLeU1uWnM3dxf12ZZG02EQz+ReDBsu2JMxzQk="
   },
   "kde-dev-utils": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kde-dev-utils-26.08.2.tar.xz",
-    "hash": "sha256-NRgMjLWLVgTipMCCjMmoZoV9IsQFvPSqIz5Wkt+lWYU="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kde-dev-utils-26.08.3.tar.xz",
+    "hash": "sha256-SeIPeNEdSxY/XLk/6lRbMnO4HH19A7t0vc7XQj0sGqg="
   },
   "kde-inotify-survey": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kde-inotify-survey-26.08.2.tar.xz",
-    "hash": "sha256-8g2s64X5ReqP/jO24y7qsmDagPp5MyzJm656WkeuZ0E="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kde-inotify-survey-26.08.3.tar.xz",
+    "hash": "sha256-DDY4K1Hs5OguYHm0GTHuT4FcZN2J/OOw1zDuZOAfQOI="
   },
   "kdebugsettings": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kdebugsettings-26.08.2.tar.xz",
-    "hash": "sha256-3C9FqawAAsbrbfxZEzJGD9Api5cOc7+9vJgEhMnWfmE="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kdebugsettings-26.08.3.tar.xz",
+    "hash": "sha256-ycXuiZonZgHiCvhhtC9zdq+Db866wu0VQ5FEqvEuybw="
   },
   "kdeconnect-kde": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kdeconnect-kde-26.08.2.tar.xz",
-    "hash": "sha256-79nVje6mhX8Y0Md8i8aBkoOag+TUpRj8gppyVFmj26U="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kdeconnect-kde-26.08.3.tar.xz",
+    "hash": "sha256-9VShkMwVA58SrxSx9MzbN1SjCDJ2I6dQvD9PWbWSOf0="
   },
   "kdeedu-data": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kdeedu-data-26.08.2.tar.xz",
-    "hash": "sha256-PS8RNL6gIKDSN9GG3Dsw72n2wxOiyjHQILZ5e96uGBM="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kdeedu-data-26.08.3.tar.xz",
+    "hash": "sha256-yTdCvhgS8K/Zwm0DTZEOvybmOC3KVM9V2suxn+c4UHU="
   },
   "kdegraphics-mobipocket": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kdegraphics-mobipocket-26.08.2.tar.xz",
-    "hash": "sha256-dx+2NDF3zJthq4P9ptMu0+h7V94M4nRM6GsA+EiLYwA="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kdegraphics-mobipocket-26.08.3.tar.xz",
+    "hash": "sha256-6l2XjGYzL9N3+X1oO0w5AhM/IreuxYb8yegQMH8vHzg="
   },
   "kdegraphics-thumbnailers": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kdegraphics-thumbnailers-26.08.2.tar.xz",
-    "hash": "sha256-LRaQfWMLzlCxsHLy810MV3wXi3lNzIAURDEwy7Uu1ig="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kdegraphics-thumbnailers-26.08.3.tar.xz",
+    "hash": "sha256-Up6jk9ENjPbWdntznoFrVw3GSQ0AnZWtj/QR0L+TW4A="
   },
   "kdenetwork-filesharing": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kdenetwork-filesharing-26.08.2.tar.xz",
-    "hash": "sha256-SArANNEYYRHdxlLhrqQZuY4y4U1dEUKR6DSyyz9wR10="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kdenetwork-filesharing-26.08.3.tar.xz",
+    "hash": "sha256-u4noB8Qf1tyGnxii6Pls1tOegA63VOjuUSNOBwWSjh0="
   },
   "kdenlive": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kdenlive-26.08.2.tar.xz",
-    "hash": "sha256-EBnNojQppSbjotvdLsk0Bv7wyJyiQ68W36Fqya6Ka/g="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kdenlive-26.08.3.tar.xz",
+    "hash": "sha256-S/o9yFbsq9Hxsyg3QVkTUOM/0BQfh4vPYzFFDuStyu4="
   },
   "kdepim-addons": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kdepim-addons-26.08.2.tar.xz",
-    "hash": "sha256-0B6pm255OPBfDTtjMsYOGkFIoUiD8bSKzWmVHZXDncI="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kdepim-addons-26.08.3.tar.xz",
+    "hash": "sha256-QvoBkyZ8/bV/HbQ+M2X+QsSpC6G7ARnYW+se8NUVKqE="
   },
   "kdepim-runtime": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kdepim-runtime-26.08.2.tar.xz",
-    "hash": "sha256-6eJ0Zfqf390Gj/8Y5S9iEYx232K0TkmpafiR1rRxfho="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kdepim-runtime-26.08.3.tar.xz",
+    "hash": "sha256-zNI9ZX4saksJ9I6y1tg4WSsLptvS5l+Zw136eIsvLEA="
   },
   "kdesdk-kio": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kdesdk-kio-26.08.2.tar.xz",
-    "hash": "sha256-1uf8Pl97a0MjNwdMkfryKa7sFKEVl8Vy7xLpKuDRSNk="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kdesdk-kio-26.08.3.tar.xz",
+    "hash": "sha256-R5O7ozgKuIS1LGy4FQ72GrpKH5UmgNdLmUVCRN9yyIU="
   },
   "kdesdk-thumbnailers": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kdesdk-thumbnailers-26.08.2.tar.xz",
-    "hash": "sha256-AdZ6cpEg7wXrRja1SmUYZv5RyMrkC4x1iuIHIIleyFw="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kdesdk-thumbnailers-26.08.3.tar.xz",
+    "hash": "sha256-3chTUCllDRNbw24bqtIQMiaNnTA/t3O9Q8ttOj93f9c="
   },
   "kdev-php": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kdev-php-26.08.2.tar.xz",
-    "hash": "sha256-Q+4JfFlZm3zq2vgf/s4rxVhEKCHxWKXI7CQfXzSu0rs="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kdev-php-26.08.3.tar.xz",
+    "hash": "sha256-vvz6723rIy/MDIpjFwbvW6k3r7XMVgXBovDdvT1t8hE="
   },
   "kdev-python": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kdev-python-26.08.2.tar.xz",
-    "hash": "sha256-XofrEU9OvOuK3rKKJRZcUik3AqacE+8uX7fxiyCwprA="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kdev-python-26.08.3.tar.xz",
+    "hash": "sha256-E8hvMGXZ63y4PnrWhtLmr1hvIwIKVaXdfE4ziuPQZco="
   },
   "kdevelop": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kdevelop-26.08.2.tar.xz",
-    "hash": "sha256-8XoGTdbLjLvVNFs8Dszf8QLFf3rkSEr/zbFyycrOXeo="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kdevelop-26.08.3.tar.xz",
+    "hash": "sha256-MJCWcyQfpf18zjHXwo2HR8Lec4dOkEHvxRh2T/wzcmc="
   },
   "kdf": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kdf-26.08.2.tar.xz",
-    "hash": "sha256-nB+NbuCfNVBfFWLk5YAwOku/ZQWTadSpos4Q9R70m64="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kdf-26.08.3.tar.xz",
+    "hash": "sha256-enKip51X1qp1yuWFSNsQpU8L9G6gi13qLJp+38j/fW8="
   },
   "kdialog": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kdialog-26.08.2.tar.xz",
-    "hash": "sha256-7Upv3igy0sAmXIVbKocaayu1oioZSe2u1n9E29qEvyA="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kdialog-26.08.3.tar.xz",
+    "hash": "sha256-ZMvfMNKfJsBTXWZJSjAyhg5wCSLetEs4OeKrFx5jmmY="
   },
   "kdiamond": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kdiamond-26.08.2.tar.xz",
-    "hash": "sha256-xqc+ttEBYjyc19OsDqkVXG4lawxtt95KLICTEK3ScQk="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kdiamond-26.08.3.tar.xz",
+    "hash": "sha256-b5cxbXSo2eji2M3JQS2DAOyHrz3YiXLgAboGU6EKX84="
   },
   "kdominate": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kdominate-26.08.2.tar.xz",
-    "hash": "sha256-cuAufSBl8gNlvEriRkmoEOAmMrPsXEz/IghUtosfzj8="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kdominate-26.08.3.tar.xz",
+    "hash": "sha256-JItrtktRvM2DRiRQPaEWM9tpdTtVxyL1VXOSEn9V1Qk="
   },
   "keditbookmarks": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/keditbookmarks-26.08.2.tar.xz",
-    "hash": "sha256-VMNMJSlnZ9fng1luTeMzyD/SofPKBK9wqh+5h7134xk="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/keditbookmarks-26.08.3.tar.xz",
+    "hash": "sha256-IIl9QxV96217qkbKw+qFdXtoXiXZew4gY+GMRmvP30o="
   },
   "keepsecret": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/keepsecret-26.08.2.tar.xz",
-    "hash": "sha256-nfx4iSfFNsCjdTf/seS2tODb8rHja/tfvMXcxyWgUd4="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/keepsecret-26.08.3.tar.xz",
+    "hash": "sha256-Sa3dNlOffSg82ZyPqjHQlR0l1oHvFoO4vfVj4ky8pi8="
   },
   "keysmith": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/keysmith-26.08.2.tar.xz",
-    "hash": "sha256-wExTYuPVCUekF1Qi8M+YVtMhhxH0PaW4vxhk2v7K4lY="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/keysmith-26.08.3.tar.xz",
+    "hash": "sha256-6zOepxhdHPt0CqQK3pcS/D0xaT5dw7UqGe2UDJ+YfWE="
   },
   "kfind": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kfind-26.08.2.tar.xz",
-    "hash": "sha256-lkDnzWR9olxLWxVJAW9CSj1bcidRsjNm1xCEnNFNBcU="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kfind-26.08.3.tar.xz",
+    "hash": "sha256-TOG+rj+SicaF6yrw4CB6al1LrvANKFC3dCQOKlAeTUI="
   },
   "kfourinline": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kfourinline-26.08.2.tar.xz",
-    "hash": "sha256-Nta2kbfJ1FIApyX6pw8tq+OyrlPymTZ33j/aDkRbHLQ="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kfourinline-26.08.3.tar.xz",
+    "hash": "sha256-IhlEBGHN60tla+HVTIK3NV2ozG9u49VVS235qaLVGdY="
   },
   "kgeography": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kgeography-26.08.2.tar.xz",
-    "hash": "sha256-/ee9nidXhuYBGDkM8NEGlkE8QE4HcltCBVns26+q7k0="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kgeography-26.08.3.tar.xz",
+    "hash": "sha256-X6oFee98uQjCAvxzL/ZiUPERq+hDnepTkGOThfjOhfA="
   },
   "kget": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kget-26.08.2.tar.xz",
-    "hash": "sha256-OpnHhZLh1TlAACoOV+TdP8BY3Es69ro3K3f4Ejx3MK4="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kget-26.08.3.tar.xz",
+    "hash": "sha256-Y4AyUdiRXeZTxz6xd8ZreGNpz3u8jP6A9PlrzCH5QaM="
   },
   "kgoldrunner": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kgoldrunner-26.08.2.tar.xz",
-    "hash": "sha256-rrfoLTFjkV4Ek69NnPgEXh9eXLmKQz7xNpe+N0skYtU="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kgoldrunner-26.08.3.tar.xz",
+    "hash": "sha256-h9mg+5txr2Ssvl4JxhR815kMHqCw7MkanRYHBDHdmnM="
   },
   "kgpg": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kgpg-26.08.2.tar.xz",
-    "hash": "sha256-MdnJjjU4gu/2uCGFcu7BkY9/tNHUts5ZWgLId749mFw="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kgpg-26.08.3.tar.xz",
+    "hash": "sha256-frwgdUWurDuHl9LdPdBuKPJeh/pOBBBAcQCGnbzR02E="
   },
   "kgraphviewer": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kgraphviewer-26.08.2.tar.xz",
-    "hash": "sha256-KEGvjCIo+TP+vQw66JkjaQkjspt7mg4Psuvux00VMXc="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kgraphviewer-26.08.3.tar.xz",
+    "hash": "sha256-BP6ng+4UYmff6xTETRJemLMCQf93ZJQlXcAmsjRBZOg="
   },
   "khangman": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/khangman-26.08.2.tar.xz",
-    "hash": "sha256-MdWk1MWb8SM2wnxBdaYDJ8nKr3tFlnCPQh5ynj6RYpY="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/khangman-26.08.3.tar.xz",
+    "hash": "sha256-JSPpT77S8jES5ggQO41WXzwYWkWyW2kqvMl0MyC1y88="
   },
   "khealthcertificate": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/khealthcertificate-26.08.2.tar.xz",
-    "hash": "sha256-MoqFfJwmWc4DP5PCCXuFJj2XHeYsnOoKIKjJJ9rP9dE="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/khealthcertificate-26.08.3.tar.xz",
+    "hash": "sha256-HXlcHR/lopQGXn0JPzf749IFnWWXnHrvBL+E6hvmHX0="
   },
   "khelpcenter": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/khelpcenter-26.08.2.tar.xz",
-    "hash": "sha256-O+NBe4Mm7kmgLoOmGHaY13cgf5fS7YlzszdVJHmOtEw="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/khelpcenter-26.08.3.tar.xz",
+    "hash": "sha256-ijEZ8c6blU4s2YYfqzR9WENBkRyWwxPMY78GmlzMOEw="
   },
   "kidentitymanagement": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kidentitymanagement-26.08.2.tar.xz",
-    "hash": "sha256-8USPmrDeHqpailLlk4AExhcQBRzimUzDttHbn6FZwgg="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kidentitymanagement-26.08.3.tar.xz",
+    "hash": "sha256-FHLOJXLSEmxc3W8CjrHpdOS7oF7s/OnqQxI2yvFLZKU="
   },
   "kig": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kig-26.08.2.tar.xz",
-    "hash": "sha256-a945lCNITHTO7iqsIoQbp2G4LX44i8Cm62lxC9jvyqI="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kig-26.08.3.tar.xz",
+    "hash": "sha256-E5y6BGK9Zse/5j7Q4gTeujcTFvR0A1LnoFGQbleEpvc="
   },
   "kigo": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kigo-26.08.2.tar.xz",
-    "hash": "sha256-6tQAlhAKEMVktIANhBvqDreRTZBM3olnficmEmYnhMU="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kigo-26.08.3.tar.xz",
+    "hash": "sha256-i+mdNXeMYpY7dNC02EiBfchgZI1ezN7rN+Y7Dhj/bNw="
   },
   "killbots": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/killbots-26.08.2.tar.xz",
-    "hash": "sha256-x387AQ2NOxGrAr6iGIc3H3CRyqUVyKwNLjOZzKMNj4U="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/killbots-26.08.3.tar.xz",
+    "hash": "sha256-2ZygBm9ZUPDSEj2vnt+dfT06elRBBwUS/JZYFM8lpLI="
   },
   "kimagemapeditor": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kimagemapeditor-26.08.2.tar.xz",
-    "hash": "sha256-puTf0gjEKYR1jOcBhcQJkDKCIMNlShTGrWipYy6+jLc="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kimagemapeditor-26.08.3.tar.xz",
+    "hash": "sha256-u/2cz8h0WSXLQxQn+PkkSgSSgO5E/zjrHXFRPrwjWi8="
   },
   "kimap": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kimap-26.08.2.tar.xz",
-    "hash": "sha256-cxX8sMCyEydTeCKbezGkI5rNOY/79o/UlMs6pmKlHpE="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kimap-26.08.3.tar.xz",
+    "hash": "sha256-s8dONlLwss7WuxDDVkct3KSLF3KNI8ElmNGg97wvl2o="
   },
   "kio-admin": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kio-admin-26.08.2.tar.xz",
-    "hash": "sha256-8Sr/mJE8kebragnK/e2+o+4uQ6bVWejsmNC3K1TMMuo="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kio-admin-26.08.3.tar.xz",
+    "hash": "sha256-7alHsqXK0+kOMOpbK1SA/lp1Tw68/FnETLTCGhXCrEM="
   },
   "kio-extras": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kio-extras-26.08.2.tar.xz",
-    "hash": "sha256-tfyYVS7qH5J5+x8Dx+P/s2pG/93Qvwu6mGgzHYxGHm4="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kio-extras-26.08.3.tar.xz",
+    "hash": "sha256-X/HhCRsWLNAsImiApq+T5pCKsymTtCD76PwQcY4Wh4A="
   },
   "kio-gdrive": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kio-gdrive-26.08.2.tar.xz",
-    "hash": "sha256-uc5NEONNBgdH+zNGqMTTh1p+2HwhA1sUO/sUEBOaS0M="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kio-gdrive-26.08.3.tar.xz",
+    "hash": "sha256-yFWMu6zHPRgoM+/oXTuQlge23i30PdDLqqwt6B/arUI="
   },
   "kio-zeroconf": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kio-zeroconf-26.08.2.tar.xz",
-    "hash": "sha256-vddJz6fU/KESQTz4RMlhnwMa2wJb1NSPn1ddWvrVOqI="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kio-zeroconf-26.08.3.tar.xz",
+    "hash": "sha256-/F+zo6nvx51BHUliQW5DSiTbA88Dl2EF+oL9fnvmDps="
   },
   "kirigami-gallery": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kirigami-gallery-26.08.2.tar.xz",
-    "hash": "sha256-dUV/jA6TWiMkajYC692FAppBHoCOIHLdYW5OqFPKMic="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kirigami-gallery-26.08.3.tar.xz",
+    "hash": "sha256-jEpyEBcDuqquMa5EorvEHRxZyqjVcn22F0/iGMcHROI="
   },
   "kiriki": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kiriki-26.08.2.tar.xz",
-    "hash": "sha256-AAKHF68tvL2m7T2VWKoeAT2BGlyWvMLQpoFGXfFgLBs="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kiriki-26.08.3.tar.xz",
+    "hash": "sha256-Za+2mKJiSYdmlSriudDC01RPgBdYLn1Y6YfILYTanrA="
   },
   "kiten": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kiten-26.08.2.tar.xz",
-    "hash": "sha256-7gfjRQ3YNfhuwVv9vADQsU6NMDC0Fz1mUPGiPSYTvJw="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kiten-26.08.3.tar.xz",
+    "hash": "sha256-KADuJrzT1G3LmlLzqwdGhw9dk8jdmjeKuSQi3cI08oI="
   },
   "kitinerary": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kitinerary-26.08.2.tar.xz",
-    "hash": "sha256-Xh8K7sdodHqOXpPS4HWfoiDzcZHJzhyj/6FYmKmKH0M="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kitinerary-26.08.3.tar.xz",
+    "hash": "sha256-7GNh8K3o9lfp5TSU4MWPuZpHEdv1ZlsUaJSr5WkgEcI="
   },
   "kjournald": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kjournald-26.08.2.tar.xz",
-    "hash": "sha256-+s47D4sqJSuuaF9u3AYHdurUATPPDdwXGWYhiElXnac="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kjournald-26.08.3.tar.xz",
+    "hash": "sha256-h5YQTAzps7FcJhLSjPXR8UhQLMh/7cs/hK6Cc54jsE8="
   },
   "kjumpingcube": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kjumpingcube-26.08.2.tar.xz",
-    "hash": "sha256-ZHDMSegNTzQ7JeQB1Ur4TeABOFJWWfzWv2t10QXcjXY="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kjumpingcube-26.08.3.tar.xz",
+    "hash": "sha256-po9NvUkhdmcnp86/4bABasuQCL+quZBjkr+MLmttTBM="
   },
   "kldap": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kldap-26.08.2.tar.xz",
-    "hash": "sha256-F/s+KJaSWZtqoK0sPUCeE/Utq81ic1ROtWjPbwJbrFk="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kldap-26.08.3.tar.xz",
+    "hash": "sha256-o0YOzmGrK7SPbu8kN1MXwi6JczaRK8lbqf7PsNIVl8I="
   },
   "kleopatra": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kleopatra-26.08.2.tar.xz",
-    "hash": "sha256-s0gpBMCbrFOUsnQywfkbZoYOn6uzO0gwLCQIbXZybF0="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kleopatra-26.08.3.tar.xz",
+    "hash": "sha256-aQDQWPKfs5XqbmN/jWBVcDa9rX49w4ezmoC/6rmsOLQ="
   },
   "klettres": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/klettres-26.08.2.tar.xz",
-    "hash": "sha256-VgToypHHGasvVNwtTWTjnCLb2NCiYzxqZEZfoJMpzEg="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/klettres-26.08.3.tar.xz",
+    "hash": "sha256-xirReJboxsG0mA29Oah1N7Q73/JhxU+yh84dDHT28Og="
   },
   "klickety": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/klickety-26.08.2.tar.xz",
-    "hash": "sha256-cU8JwJNMxdBLB9slc09jWil3tyLEr5JUIBkLSjEHqqI="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/klickety-26.08.3.tar.xz",
+    "hash": "sha256-U0dQ8vpBEjeDYtKjWbruzLbg7gIGzZZtMLlhWI4uj6M="
   },
   "klines": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/klines-26.08.2.tar.xz",
-    "hash": "sha256-xBcbMjaQth9trunUuTTzcLKNiZUFyaVf/deF5T70490="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/klines-26.08.3.tar.xz",
+    "hash": "sha256-kFU7VP7ASlSVnHWyz1eyMuduz1wES84UOMt/zCDPo4o="
   },
   "kmag": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kmag-26.08.2.tar.xz",
-    "hash": "sha256-H2KvP5afl9Ms3a+0bgkws0aqIWiuz/nL3WdEf2t7CII="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kmag-26.08.3.tar.xz",
+    "hash": "sha256-z9W5TVcuj5g4X1wKnPPOY5znIMonCJrRKgaZ2UfSSgg="
   },
   "kmahjongg": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kmahjongg-26.08.2.tar.xz",
-    "hash": "sha256-0QS8ZRfNRZz2cXheYYz7eMFWVm1DCJAS2Nj1dFnaw6E="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kmahjongg-26.08.3.tar.xz",
+    "hash": "sha256-HWr4QD2k9SG/M0NCMX8Ppv5XVRxIUyfCRoG/tymTHJw="
   },
   "kmail": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kmail-26.08.2.tar.xz",
-    "hash": "sha256-EHxbOkxgUlD3YHPAHg6Otzz6yWm9hT0uH93QEclPTng="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kmail-26.08.3.tar.xz",
+    "hash": "sha256-tn09R6t3KiiRahYzMC4JAc7WXTZjilgGzwxxNLZXBDY="
   },
   "kmail-account-wizard": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kmail-account-wizard-26.08.2.tar.xz",
-    "hash": "sha256-EsgAEceb2d96RS2REIb+YxZOSlH9wnScNmtRQEshqYA="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kmail-account-wizard-26.08.3.tar.xz",
+    "hash": "sha256-3UQn9a4qET2sE4vNL/BqHXPnDKV+oPLnI95Q5VZB0F0="
   },
   "kmailtransport": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kmailtransport-26.08.2.tar.xz",
-    "hash": "sha256-ja5j4G4gFPA7fmACqNz5vFMjFzrA4SpmzmPLcar+yss="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kmailtransport-26.08.3.tar.xz",
+    "hash": "sha256-bfff7TkMAWugRgyr+bg3Q7eORYoqUQUcxzjtrcXHp84="
   },
   "kmbox": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kmbox-26.08.2.tar.xz",
-    "hash": "sha256-pLCJFVhNC37F+iitrh6z0LxjodlfFeQL+uUpUF0DB6U="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kmbox-26.08.3.tar.xz",
+    "hash": "sha256-uJfiw2CysuDTSrGWzvTJ6ECSDmAB33NTj6BUB8QnC60="
   },
   "kmines": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kmines-26.08.2.tar.xz",
-    "hash": "sha256-uI46jn496ssvwRPZfezrBWYtGIqWOdUTrNNKKojSXqg="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kmines-26.08.3.tar.xz",
+    "hash": "sha256-qn/6ITiuig2GgOLesyiuwVDkPLUlIxsOt4VZ+PGrbag="
   },
   "kmix": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kmix-26.08.2.tar.xz",
-    "hash": "sha256-JeUqL1E6/ew7bHQr1aJ58ie8/hdFVdyyiLbGHgiAkaI="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kmix-26.08.3.tar.xz",
+    "hash": "sha256-dS1JwJ7ShKi7hFni3+fZ/ivqaBsXL6enFgnVYBPdb6g="
   },
   "kmousetool": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kmousetool-26.08.2.tar.xz",
-    "hash": "sha256-Xql+wEYwJa3MU4zfFD8wUvG/X/Dk6N6XJAV4h/GmDGA="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kmousetool-26.08.3.tar.xz",
+    "hash": "sha256-Extkqf3wRuBFo4si6DPIKYTTxCViDeRE/iyim48Yrvw="
   },
   "kmouth": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kmouth-26.08.2.tar.xz",
-    "hash": "sha256-QchjWRxEZX0m7SQSkt1o5kHRUyay0KPkJaHnecFiPPI="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kmouth-26.08.3.tar.xz",
+    "hash": "sha256-YbrllMTDVZO2KHP63gCtEdRWynVsx1qBvT9aMj7ckeY="
   },
   "kmplot": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kmplot-26.08.2.tar.xz",
-    "hash": "sha256-eCC2Dzoxht5iaxwa9sAQJw3QAarNWgaRSUkSDNlhM88="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kmplot-26.08.3.tar.xz",
+    "hash": "sha256-nX8WxP1GTm3WVtMo4RXyXV/Kd7xU3oAt996oyawateI="
   },
   "knavalbattle": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/knavalbattle-26.08.2.tar.xz",
-    "hash": "sha256-QYyqTus/acipNapF2R+mgTA/WR/RRDqmRbszeG5aDg8="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/knavalbattle-26.08.3.tar.xz",
+    "hash": "sha256-6Pc5Auyjs4rsoVuoto8N8JdTJ2CKRtkW2m8AqqTOn+4="
   },
   "knetwalk": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/knetwalk-26.08.2.tar.xz",
-    "hash": "sha256-v7+3IHImWBuVY5G0oZPrhKNE5lmIlCScE/MI5sAv6Xo="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/knetwalk-26.08.3.tar.xz",
+    "hash": "sha256-NUavDLPi14B81MCi+XEEQfKB14m9IzVff8hgo7oi3Gg="
   },
   "knights": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/knights-26.08.2.tar.xz",
-    "hash": "sha256-M5wSWaguDhK7ccpReNFFQkfQpLI/JkjA+rBSYfmK898="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/knights-26.08.3.tar.xz",
+    "hash": "sha256-7l9Hw0mzQYN573ApR9y0okzrdAR4GbA4tF64fLVyyx8="
   },
   "koko": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/koko-26.08.2.tar.xz",
-    "hash": "sha256-9/zg2IWsU93T/DDUQ8v/aUtUMusHRe+uBVbb/icMWDA="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/koko-26.08.3.tar.xz",
+    "hash": "sha256-UakarkDHxgYjXCGO7jL1kEilKDlLpomUp8400mvPPl4="
   },
   "kolf": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kolf-26.08.2.tar.xz",
-    "hash": "sha256-ltNMPkgb4yU2U1/gHaPE4UU2oppattPEVSoXxZelHcg="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kolf-26.08.3.tar.xz",
+    "hash": "sha256-9UZcaAPn3lUZbDCULP5YSoc90rW0jupzXvBFpm0wWyI="
   },
   "kollision": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kollision-26.08.2.tar.xz",
-    "hash": "sha256-JpaxrD6NQvLUuyKb2aw5jUapfZSMaxiolBpbKHWlNP4="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kollision-26.08.3.tar.xz",
+    "hash": "sha256-p1r+t+9vBmD6Y9MoezuzQAkvTggT3KZ0BlbDQlLIkeY="
   },
   "kolourpaint": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kolourpaint-26.08.2.tar.xz",
-    "hash": "sha256-HN5gzg1/TDlituB1Xwg10NGi/ydeSBEL5wzfzNpas3I="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kolourpaint-26.08.3.tar.xz",
+    "hash": "sha256-9VU4DX71KfPDoTDKOcAJT+S+8x6rBSqGBKJVYNgyFCQ="
   },
   "kompare": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kompare-26.08.2.tar.xz",
-    "hash": "sha256-sb7p31hz74F0bYBpJVwobADK4Xm7irOIcPYWgG9ht3Y="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kompare-26.08.3.tar.xz",
+    "hash": "sha256-I7QU0tKmmyShi45jqkXRjNlul/jcoCyMk7+2VR+77JY="
   },
   "kongress": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kongress-26.08.2.tar.xz",
-    "hash": "sha256-oRiVXPAp1OZxs5bzg6sPSwc0oKcxyM5L9pDRX2jPAgk="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kongress-26.08.3.tar.xz",
+    "hash": "sha256-oJ6oj7NFHBhTunjoFEEPXBExg7Moz1HeVAHHH9eK3Nw="
   },
   "konqueror": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/konqueror-26.08.2.tar.xz",
-    "hash": "sha256-3xPM8DULiYrTXBLxWldCKXiJRfWaNSQy2Qrhrpt7Jzs="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/konqueror-26.08.3.tar.xz",
+    "hash": "sha256-3oM3F5HPWCwZzlHNoQiaIcakXDSlZLc88d+cEvpHrJU="
   },
   "konquest": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/konquest-26.08.2.tar.xz",
-    "hash": "sha256-dN4nKxd46/eCW/JBEageS/VOFvI7nNIykUTb2MPz2RQ="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/konquest-26.08.3.tar.xz",
+    "hash": "sha256-0TZZPTFC3iI/+tg9vCDtxwl7vupBEhnQ/6yLTk+eT78="
   },
   "konsole": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/konsole-26.08.2.tar.xz",
-    "hash": "sha256-IVSgOpUsKb5DXe//1MiPnS7/RKVc36M7Fqj8e/2Xghc="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/konsole-26.08.3.tar.xz",
+    "hash": "sha256-MYnR0EgwD74GKOqwAbjqEb/W/k+2wLurx8WqBGHa1DA="
   },
   "kontact": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kontact-26.08.2.tar.xz",
-    "hash": "sha256-PSYDLa1fB3OcXCTGK6VqWUik4lhA3ysB94Hq9lAAxfw="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kontact-26.08.3.tar.xz",
+    "hash": "sha256-0BMUwM3ip8dfAXi2QMSjKs4PQhpkDarjQPXBdUBupNY="
   },
   "kontactinterface": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kontactinterface-26.08.2.tar.xz",
-    "hash": "sha256-wxip6u+d+PPjvOUV9DecUoQlX3sstCSVCufMX/+Z7KM="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kontactinterface-26.08.3.tar.xz",
+    "hash": "sha256-A19tjexrV417D5q39tvuBRY/s5YGs3uxxBAVfwPrL+U="
   },
   "kontrast": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kontrast-26.08.2.tar.xz",
-    "hash": "sha256-nLc5Y39KpXrFCsD3/TcZNf4KfqHTJLnntY/7rCBErUg="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kontrast-26.08.3.tar.xz",
+    "hash": "sha256-DRvdVukvj00aITUi0tryD/Gmw3GyTEV8F6yxTWdgkQ0="
   },
   "konversation": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/konversation-26.08.2.tar.xz",
-    "hash": "sha256-CzKuNS0YauZqYZtYwM+ARqmYdytnmuDpy4JIKS7nzZI="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/konversation-26.08.3.tar.xz",
+    "hash": "sha256-f8fA3FxzcYT9WH5apsraIjTrfwz3W91UJS6n/iWTAoU="
   },
   "kopeninghours": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kopeninghours-26.08.2.tar.xz",
-    "hash": "sha256-F/ZxBiX1igabIP9t42Iyq/tMTM3ZDZP3ObX7ahFyaxQ="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kopeninghours-26.08.3.tar.xz",
+    "hash": "sha256-DXhSd+OL834b7V2FdJxI9/wiij+UuZUjb0v1LbRFJBo="
   },
   "korganizer": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/korganizer-26.08.2.tar.xz",
-    "hash": "sha256-4Lc25FKgID4mUlWh5GwnUm/iPYXoqouLYsQM15sh3M4="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/korganizer-26.08.3.tar.xz",
+    "hash": "sha256-iHbSbWpVKLMsp6rd/YepaSj8e5TPM/Hgesz19scqyqQ="
   },
   "kosmindoormap": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kosmindoormap-26.08.2.tar.xz",
-    "hash": "sha256-IpAgSWuE+Jm1eZPpnJwvdQmJvLb75wlhC3gTsB8DjB4="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kosmindoormap-26.08.3.tar.xz",
+    "hash": "sha256-cPhFPO52F3jCzXCh3hiZ55f+mUemFqPGaigG0qThBxE="
   },
   "kpat": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kpat-26.08.2.tar.xz",
-    "hash": "sha256-b0tp695WAtgI/oV+mJVoJVviw6m482yK2qlZ/lKbGhc="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kpat-26.08.3.tar.xz",
+    "hash": "sha256-BoHZ8MVdK5wb5u4KMJVPHnP7z2wWUR4ZpgIJXKwJ5FU="
   },
   "kpimtextedit": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kpimtextedit-26.08.2.tar.xz",
-    "hash": "sha256-gHg3sxKrRqvI+UrBjn9psdpCuLPkN+5aYoWSwwIxiNQ="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kpimtextedit-26.08.3.tar.xz",
+    "hash": "sha256-D0dPkxBMQu7NsEeU9VObd+qBiiVxkzi8ganNWf4Gn8c="
   },
   "kpkpass": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kpkpass-26.08.2.tar.xz",
-    "hash": "sha256-HiaeKhUX+RzNB3bcE3/s6BufG8I+3IzO2QKLE4qVzB4="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kpkpass-26.08.3.tar.xz",
+    "hash": "sha256-jcV9CDsC1fF3dUf/7iW1XEa4ZpaeXBHt2y6CseDxUdw="
   },
   "kpmcore": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kpmcore-26.08.2.tar.xz",
-    "hash": "sha256-fi/zHFlAT+4DA2DBa+h3BuPpTDMi0XTDOjL7SbE9XVk="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kpmcore-26.08.3.tar.xz",
+    "hash": "sha256-3oQweiIz52Gp03rBq0ETY2EzEqWrws40izZq4IHaZEs="
   },
   "kpublictransport": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kpublictransport-26.08.2.tar.xz",
-    "hash": "sha256-kpsOEklIkrTjBmkZAG4Nj0fTYREeQr3gUC37Y46T/mA="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kpublictransport-26.08.3.tar.xz",
+    "hash": "sha256-YDrZeT62MVGsCNDTL8Ghi8nLSj1cbQXkH8990HPeR6c="
   },
   "kqtquickcharts": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kqtquickcharts-26.08.2.tar.xz",
-    "hash": "sha256-kN6yX9HB31zDb2qo68OTF0ISWAw/1NHCzEfWGXwwgVE="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kqtquickcharts-26.08.3.tar.xz",
+    "hash": "sha256-pCrPEMoMMlTKMrFI+PZr+zyNOoxnKIpJp8tbnADim+0="
   },
   "krdc": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/krdc-26.08.2.tar.xz",
-    "hash": "sha256-hi03Xz4fZ3q2LtOzee4v9ukMJf1NBL5ri2ZYw1qNwZY="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/krdc-26.08.3.tar.xz",
+    "hash": "sha256-lwCiC8S0Wr6q4HMeR6r3UyEImsj0AR5m5S1+WvzQjkw="
   },
   "krecorder": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/krecorder-26.08.2.tar.xz",
-    "hash": "sha256-Nr0e4tbNJ7ZeUP4M0p2KHKe8fQbhhqdiXGS20kqLL3k="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/krecorder-26.08.3.tar.xz",
+    "hash": "sha256-bAyM6pQkFiW+9BCAJrV+0WGZ0eWKbDw7jNBgRKbBYfg="
   },
   "kreversi": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kreversi-26.08.2.tar.xz",
-    "hash": "sha256-3GL1Ah/5343s5maJEBrz0amxTfoEV28hvFAhdv//RbE="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kreversi-26.08.3.tar.xz",
+    "hash": "sha256-yL4WtJxfxwH4l3/BgM5QyB9RvHxcwmgV3MIV6vGyxTI="
   },
   "krfb": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/krfb-26.08.2.tar.xz",
-    "hash": "sha256-2WVfttiMG2yvVF3aejO39yK1v880N7Y8wOrxBAyFc+4="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/krfb-26.08.3.tar.xz",
+    "hash": "sha256-M9VXsnRoTDr4GTp8zZoglvWFPO74mfXuJiCyAw8ygHs="
   },
   "kruler": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kruler-26.08.2.tar.xz",
-    "hash": "sha256-5aVUTaBDsGf+7/OGiQy5wKUpJidJNVncfGSdyU4gH2c="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kruler-26.08.3.tar.xz",
+    "hash": "sha256-+z8BerfBARPLzCnwmUjBBARoxnAfdl+kb7JFkeDUzms="
   },
   "ksanecore": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/ksanecore-26.08.2.tar.xz",
-    "hash": "sha256-Uytp7xftKceHsNpAUBF/s/q2SZJC0j+SB+XViUyqq5o="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/ksanecore-26.08.3.tar.xz",
+    "hash": "sha256-Ng+HGT7W3Wcp5nzgkJbfF0P4kuE9tDtuA7AqigNlJN0="
   },
   "kshisen": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kshisen-26.08.2.tar.xz",
-    "hash": "sha256-0HMnsau3BOElaj9X00RXocJGdFGG3t/MO7fZpjWnesk="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kshisen-26.08.3.tar.xz",
+    "hash": "sha256-7BWlRlrd/RuFV1a5C9Umo15dzdYS+DeBhg1z/IyhpmY="
   },
   "ksirk": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/ksirk-26.08.2.tar.xz",
-    "hash": "sha256-Hys/2QMQlHSLaDDjhPr8amergd8P+1Wrlw8FYhUS5uM="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/ksirk-26.08.3.tar.xz",
+    "hash": "sha256-ILkHbdcSNADUsZarVOhYtd6uFDCgwCgbVAL2VV/lqeU="
   },
   "ksmtp": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/ksmtp-26.08.2.tar.xz",
-    "hash": "sha256-jZSIFbvNf09cPxnjFlESTjZ3HfGcK9EM1odjAj0kseU="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/ksmtp-26.08.3.tar.xz",
+    "hash": "sha256-kbDqE1I8MUpijT3Y1NIlmPPsHeDapoznmucySv0m6NU="
   },
   "ksnakeduel": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/ksnakeduel-26.08.2.tar.xz",
-    "hash": "sha256-ZWuHlreY9z136ECX/aqPFXLzbI4u9X0LTXQ+ss8Ogu4="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/ksnakeduel-26.08.3.tar.xz",
+    "hash": "sha256-+4EkigsI0LFgQkKWhUskPuqr+qpklFw2x7R+WHAs/CI="
   },
   "kspaceduel": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kspaceduel-26.08.2.tar.xz",
-    "hash": "sha256-kNzSqqNLxm/zUP+VjWCkA058pzWbyD7elj7fRypBAN4="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kspaceduel-26.08.3.tar.xz",
+    "hash": "sha256-jME7pMi2LiUs4rmmJrMRK6EtDr1w8p/njzqpWDTJf0E="
   },
   "ksquares": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/ksquares-26.08.2.tar.xz",
-    "hash": "sha256-zJvThPAiW4wvu6IbO50Z2KoDJE28pmuRtmlYZXD9Pl8="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/ksquares-26.08.3.tar.xz",
+    "hash": "sha256-iB917a7yMDJu8nWY1/Stu03y/NMhPUEvBt1f7eb+3FM="
   },
   "ksudoku": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/ksudoku-26.08.2.tar.xz",
-    "hash": "sha256-LCc3R97HGMOnoJ5Z82GcPDMwQ4qbgo3o0mEIIGE72mY="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/ksudoku-26.08.3.tar.xz",
+    "hash": "sha256-CasM67rQoV6Vo5+XL6oN3QBLU3b+xv2L5vaj69NYCyA="
   },
   "ksystemlog": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/ksystemlog-26.08.2.tar.xz",
-    "hash": "sha256-Fl9rJuXLqrE/hbfT3EoNNNhAAY/S4B7W8Xqjiri4QGs="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/ksystemlog-26.08.3.tar.xz",
+    "hash": "sha256-vK5hbXppqMweCQrvGvBi01MddwvGAzlfX7v7rq4pXto="
   },
   "kteatime": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kteatime-26.08.2.tar.xz",
-    "hash": "sha256-YQ7RGLOnQxP7EsSmOVALzBU8I5+/p7v1ZOd2cNJnAfg="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kteatime-26.08.3.tar.xz",
+    "hash": "sha256-xJjZf6hhCrcQe/7OV8IXVR6UXAdBDsLHKYCkXBGrFEM="
   },
   "ktimer": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/ktimer-26.08.2.tar.xz",
-    "hash": "sha256-PKMJyjm1O0GrGNQENGubrLm5nkuG75opWPNm8OsAMHY="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/ktimer-26.08.3.tar.xz",
+    "hash": "sha256-ZQe6TgwgGD9D3Kz7njKObED7Q2S7K4nbBI/Dl1VMfG8="
   },
   "ktnef": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/ktnef-26.08.2.tar.xz",
-    "hash": "sha256-B5UHEv7gtJZUBc4EmOZlBa35yFD9KnRjERw4pHSGatg="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/ktnef-26.08.3.tar.xz",
+    "hash": "sha256-utuTOHSECx/CVmKXvkGCsA8eouzwOF2ACoU3980gn6E="
   },
   "ktorrent": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/ktorrent-26.08.2.tar.xz",
-    "hash": "sha256-W4U4jIeuYXPPh0TOQ6NLHQTz4MIeCvQT8nDJJ946Gfs="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/ktorrent-26.08.3.tar.xz",
+    "hash": "sha256-OfTHMDf+1d2TZCVratfk/wWzAKBI2IqJ8T2TNNWh4gw="
   },
   "ktouch": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/ktouch-26.08.2.tar.xz",
-    "hash": "sha256-2aMJqsPt+7oDO3LACYGyi9g9M3GlwpO7P+gXRM+v1Ac="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/ktouch-26.08.3.tar.xz",
+    "hash": "sha256-Eucl6nIvC4VuJ0J3AhtRXnkFKXlxeZHYpkaZAoyIEwc="
   },
   "ktrip": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/ktrip-26.08.2.tar.xz",
-    "hash": "sha256-Vjr+gz6IJsLsBKMGfLsw1FEoE5k+TweaRyJflM6pmwA="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/ktrip-26.08.3.tar.xz",
+    "hash": "sha256-YgrduytPkka6aCNPyexejsGstNnIl7Q7QLxFGlzfmL8="
   },
   "ktuberling": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/ktuberling-26.08.2.tar.xz",
-    "hash": "sha256-1bRef4YdnCKyWHdgOsJp5jAjfinwp3J4lK9WpHxBcG4="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/ktuberling-26.08.3.tar.xz",
+    "hash": "sha256-0Ay74dUPlylkBlK3V/18q39dHhK+QpU9OvOVw3osMxg="
   },
   "kturtle": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kturtle-26.08.2.tar.xz",
-    "hash": "sha256-lES11Zr9+yHeAnH+uFh5Smjo1500W9elvbtwodJWaio="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kturtle-26.08.3.tar.xz",
+    "hash": "sha256-vm1LiwMqdRv0aKjVxDb1HCE3Bn8l+y89Ls/o1BXbOrw="
   },
   "kubrick": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kubrick-26.08.2.tar.xz",
-    "hash": "sha256-OGzLXMP4seZySCRDGJN3/x+HKVWKIvhG5jiCY3ZYTmI="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kubrick-26.08.3.tar.xz",
+    "hash": "sha256-Dl7IMSgTH+npdwHgnot6Ta0f/+8X4fOXA9A5Rz1qDPY="
   },
   "kunifiedpush": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kunifiedpush-26.08.2.tar.xz",
-    "hash": "sha256-UtnHolVYkINLTqdzsJaOJ0i8yrq92MBtB2uo5iis0Cs="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kunifiedpush-26.08.3.tar.xz",
+    "hash": "sha256-AVCJmVY5FWiUAcL+TdYIphux96N90JWpG+/Nt5gj5tE="
   },
   "kwalletmanager": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kwalletmanager-26.08.2.tar.xz",
-    "hash": "sha256-V5z5DJ1umqn/EDdHIIxmoXLvzzM4pfDXOE5jx54Xtmo="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kwalletmanager-26.08.3.tar.xz",
+    "hash": "sha256-qSEKbO7x/ic+rSM//N18qdux0veWJ78dKaU1NBC2dVc="
   },
   "kwave": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kwave-26.08.2.tar.xz",
-    "hash": "sha256-1P9jMwPocODpxZ63rfxLL1rYK2z7NKSzbeZUjHCEWng="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kwave-26.08.3.tar.xz",
+    "hash": "sha256-jsowZosTyDMXIdTpz2GbO7He9cr0YZRCRKv4wl61/Wo="
   },
   "kweather": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kweather-26.08.2.tar.xz",
-    "hash": "sha256-tmbI9Pi8ZmlRLsJE8Rm/2yJWM4WV8s0sWAlcmiNJvfE="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kweather-26.08.3.tar.xz",
+    "hash": "sha256-5gYlrproT7Yho9lesBhtujv4If7Kxa0caRQY+IiLKMo="
   },
   "kweathercore": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kweathercore-26.08.2.tar.xz",
-    "hash": "sha256-qKWtirjBDz6DUqqm4L33RqSJt48+vtflPk1C1SCZSWE="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kweathercore-26.08.3.tar.xz",
+    "hash": "sha256-miL+4Wuoh7IAxG5a3T5yUOBaod+XdoFFOQ6vZnfn9IU="
   },
   "kwordquiz": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/kwordquiz-26.08.2.tar.xz",
-    "hash": "sha256-ralgw0dPfJCd4E0gYFzJcOmsMX4AohWgY0mOT7I80Ig="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/kwordquiz-26.08.3.tar.xz",
+    "hash": "sha256-Z7FkGz4aEmHfoFVARLjhT+7ZtGPvxYegG8+XBDbApy0="
   },
   "libgravatar": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/libgravatar-26.08.2.tar.xz",
-    "hash": "sha256-vXHsb+/ZhAJoPdAER+DKuMKfH2kHhEYtv6qx7JUjQGk="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/libgravatar-26.08.3.tar.xz",
+    "hash": "sha256-Jkp+e71mBnx2EzZxQ/8TcFaC1jgYZMhZkWNKn5k/3aw="
   },
   "libkcddb": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/libkcddb-26.08.2.tar.xz",
-    "hash": "sha256-zxWUrcokRK74+t/BwZu56APK5fQ95EpGhx/Gz0gSHiE="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/libkcddb-26.08.3.tar.xz",
+    "hash": "sha256-jIt3rH6Qf49mDNat6+QJWzj3OUAYtdAmqyNtUrmrHJ8="
   },
   "libkdcraw": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/libkdcraw-26.08.2.tar.xz",
-    "hash": "sha256-Hk78xBbYwqP1wePB1FiTjKJDl1/NoJS5EBmZF19QWVk="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/libkdcraw-26.08.3.tar.xz",
+    "hash": "sha256-g19DKZ2Xr9N6XgO9SPl3utOIVTxc0Hn6UbG9phUeGRc="
   },
   "libkdegames": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/libkdegames-26.08.2.tar.xz",
-    "hash": "sha256-ZPXBoMeYMwV/8j+iRqk4c61lcwyCXCukYpZ0G8B5064="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/libkdegames-26.08.3.tar.xz",
+    "hash": "sha256-pUP+ZXYhNmtM2dp8ulahhE9m+MnMn7YW8I8MVRPzPRo="
   },
   "libkdepim": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/libkdepim-26.08.2.tar.xz",
-    "hash": "sha256-SiTAbXL7H5WphRn2aEfSzwacLhXNr+ryMhBR1W0Y3dU="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/libkdepim-26.08.3.tar.xz",
+    "hash": "sha256-5oY39rUiRULDyo0EL8PrEElpMT7gFIEZufk/oycR83g="
   },
   "libkeduvocdocument": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/libkeduvocdocument-26.08.2.tar.xz",
-    "hash": "sha256-/JSMgE7MqxnUGK+v0lSd2ZoOwt3KyntxAl/Dujt3NJU="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/libkeduvocdocument-26.08.3.tar.xz",
+    "hash": "sha256-wx0HLOw1rSwy811s4wVjmqZhbgbSZiYxwsC5Eg0bY9k="
   },
   "libkexiv2": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/libkexiv2-26.08.2.tar.xz",
-    "hash": "sha256-oEkjNzdK4Z2fpzpgVFG6EFNs+/UxCK9+m/d97757zQA="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/libkexiv2-26.08.3.tar.xz",
+    "hash": "sha256-f0qdqnvAUNg1DuTV/rIHEh4xmI3gyYg0eNn73lW+2Sc="
   },
   "libkgapi": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/libkgapi-26.08.2.tar.xz",
-    "hash": "sha256-CRs7bjf4zPX8vi3TVNsFlY9IiJ+HVo+tJIFauFNU/iU="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/libkgapi-26.08.3.tar.xz",
+    "hash": "sha256-IEsFsy1Q8mnApjMgHSHWa/auk6cs5XKiTGr9OK7/5cQ="
   },
   "libkleo": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/libkleo-26.08.2.tar.xz",
-    "hash": "sha256-cNzlL61i0yoxIlQr+076IM0eDj3pInO8uq5wTzLtPzI="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/libkleo-26.08.3.tar.xz",
+    "hash": "sha256-zZVnk0CvYL27oBOcA53KS1ozTAMYDbr3ulIOPVFMt6c="
   },
   "libkmahjongg": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/libkmahjongg-26.08.2.tar.xz",
-    "hash": "sha256-X1tZLlSjogKTB6MIDqmMna1D+e5Fo1ba9klllw6rkfE="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/libkmahjongg-26.08.3.tar.xz",
+    "hash": "sha256-0TxxhN/uZZbCOtTzty1ML9mwZxODp73HwMm2V74tsmc="
   },
   "libkomparediff2": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/libkomparediff2-26.08.2.tar.xz",
-    "hash": "sha256-/9wpOmkEpidANXFoqJt6YclVVXzdu2lZgBWUDRnTaNs="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/libkomparediff2-26.08.3.tar.xz",
+    "hash": "sha256-h8nmtdz2RGNELzdI5Le3moV0je9IxNZJFSYn4LGDbU8="
   },
   "libksane": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/libksane-26.08.2.tar.xz",
-    "hash": "sha256-3ZkLl3o1dfVzBPZBP1ndn2erICgozzED3LUDXv4+cDU="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/libksane-26.08.3.tar.xz",
+    "hash": "sha256-E8U6veaZGQBterc85bMxahyBUDGhoAjnaqwBzepiZHI="
   },
   "libksieve": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/libksieve-26.08.2.tar.xz",
-    "hash": "sha256-JN0zjHIVzCAx3wEe26gYob+xWBifcfF+bkKGU0txbFQ="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/libksieve-26.08.3.tar.xz",
+    "hash": "sha256-yD8Li5EFfRDdVLgegbCBpb6oYHMNR6QjMkbt1q1z37I="
   },
   "libktorrent": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/libktorrent-26.08.2.tar.xz",
-    "hash": "sha256-FAqOkLKw0vka0SqdD/loes6sRO3gwG4A1/QcqZk0C14="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/libktorrent-26.08.3.tar.xz",
+    "hash": "sha256-zJo/Qt7apobPAWcwXCjwCaWJblICBzBaXRlX1c4d6is="
   },
   "lokalize": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/lokalize-26.08.2.tar.xz",
-    "hash": "sha256-98c8d6FYzy3zOafMBA6a3ZmagzHwwrKm26LivhDq7/0="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/lokalize-26.08.3.tar.xz",
+    "hash": "sha256-H9z1Fs5LZk+qKdG2dr2+6Lf9Rd8VanM9QMEHHBAiiis="
   },
   "lskat": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/lskat-26.08.2.tar.xz",
-    "hash": "sha256-FXEB5p1ME1YSlBm0u4ICWNsrd+7tuL62PXn1vTWlpz4="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/lskat-26.08.3.tar.xz",
+    "hash": "sha256-xVmsq34YmKmJVNiyjOaQVHBRVXgoyXKvrQ1JDnE/MTQ="
   },
   "mailcommon": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/mailcommon-26.08.2.tar.xz",
-    "hash": "sha256-pposfGE60TeMi8MeidxTlBAVNNtk2dg9mvpvOrhbOdg="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/mailcommon-26.08.3.tar.xz",
+    "hash": "sha256-L412+DGPMgZeN1yHBEzfAHVjhGyaJOeNuE5vuwE7NTE="
   },
   "mailimporter": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/mailimporter-26.08.2.tar.xz",
-    "hash": "sha256-e63x4j+KNmDyDZ42OXvGAV3HDAulGCX9b0ftQFpVhTw="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/mailimporter-26.08.3.tar.xz",
+    "hash": "sha256-/Z3+5OFaki8oRXWmi9+y5FYT8ge9rtoHkH11YpNtfzI="
   },
   "marble": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/marble-26.08.2.tar.xz",
-    "hash": "sha256-4zbk3UVhJwCkkkIK6ejUakhH38QUL84Z+JEm2XlIMGQ="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/marble-26.08.3.tar.xz",
+    "hash": "sha256-t6G1LF8eQpqgcjDVR8hj4VDUxIZyz1qS+bfuqsVxgso="
   },
   "markdownpart": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/markdownpart-26.08.2.tar.xz",
-    "hash": "sha256-d4b6ZwebI93ts5Zg4G0STyvM+P6EhsOG2A6tG81BGMI="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/markdownpart-26.08.3.tar.xz",
+    "hash": "sha256-sSXhkcRNJ+CLsZRH7VCLeJFoiFELhfKD2X+Ud6Xz8ec="
   },
   "massif-visualizer": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/massif-visualizer-26.08.2.tar.xz",
-    "hash": "sha256-wFwPq2OdckQ+b4n53dUrVcMroOgwkQ0WLRyVwLbyC4Y="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/massif-visualizer-26.08.3.tar.xz",
+    "hash": "sha256-Ac4JTQyMABR6F/gVbbeMD1wxlTthKNTxTQ1CcdA12dU="
   },
   "mbox-importer": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/mbox-importer-26.08.2.tar.xz",
-    "hash": "sha256-SO97kKfONf4iU9Ji0X59dPeDkbxWYEi/UhRQ5JH4tl0="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/mbox-importer-26.08.3.tar.xz",
+    "hash": "sha256-rtIoJlB+B9mDr9UmqRChnFtRAkqAjxHfvczwgraTaN4="
   },
   "merkuro": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/merkuro-26.08.2.tar.xz",
-    "hash": "sha256-ygNttQoOPaqslr6eHaSPHo1zzl37lCvLrt83hctmqR8="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/merkuro-26.08.3.tar.xz",
+    "hash": "sha256-oy5//zfRbiAKsFFGpiVuWsC/75odzkubQPN3x8MLc6A="
   },
   "messagelib": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/messagelib-26.08.2.tar.xz",
-    "hash": "sha256-emAD0CcEKtn2mhb4TLATLLijBsKKwPpwCHtQXczKbjs="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/messagelib-26.08.3.tar.xz",
+    "hash": "sha256-mpxkzNXHIstbbmBdSATqK+UPBoc3dzfLqCVTu+eFbPI="
   },
   "mimetreeparser": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/mimetreeparser-26.08.2.tar.xz",
-    "hash": "sha256-grTjfLWbcmTvE7bowYvn1ZZm9Mv7UbWuDx16tuo1zQk="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/mimetreeparser-26.08.3.tar.xz",
+    "hash": "sha256-3Ji2GO5mujilGb5CF5OnUrrhJSrPzp4DiefQZoqfoT0="
   },
   "minuet": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/minuet-26.08.2.tar.xz",
-    "hash": "sha256-AeE8Q6v7vwrmYrDS7EqbVhjz+4uK4d7Girvr7Be9/NQ="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/minuet-26.08.3.tar.xz",
+    "hash": "sha256-hHOgSxPZxCDnJZZ6MspdyJeUUVGDujW1XhgolZGOdTE="
   },
   "neochat": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/neochat-26.08.2.tar.xz",
-    "hash": "sha256-0syGHwC5da3kgTyfQ0Cj01/yTZvKudc392iN0TNyfQ0="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/neochat-26.08.3.tar.xz",
+    "hash": "sha256-CFiJH2QRbsJYgxWLlCM+sPo8dElkA0CGjs+/QgVVXIE="
   },
   "okular": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/okular-26.08.2.tar.xz",
-    "hash": "sha256-+bOavLfGw6zl16z2afp+1HzzqnuTKotqviq72AdfyfU="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/okular-26.08.3.tar.xz",
+    "hash": "sha256-jbUnKXtOaqF7MGNzn44aT+IGaRQo/8T/VEBT4REYdBI="
   },
   "palapeli": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/palapeli-26.08.2.tar.xz",
-    "hash": "sha256-3ZIn8ZTY9xE/+72FfoXhINZUZ/mPobOSi4SFWg4zUpU="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/palapeli-26.08.3.tar.xz",
+    "hash": "sha256-cdhLH6ovX5HnziDFx6Elrxg58HVwm13WNKuIFUkOnNQ="
   },
   "parley": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/parley-26.08.2.tar.xz",
-    "hash": "sha256-5g8C5tJT4B707Hc/NbonJRl14A0g29lemAmh0B/oQW4="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/parley-26.08.3.tar.xz",
+    "hash": "sha256-Z9NTkrlyxO8TKZ3x8RUWlfgMTKqtpu7ECG07IRrfqys="
   },
   "partitionmanager": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/partitionmanager-26.08.2.tar.xz",
-    "hash": "sha256-GfLjj3mCuLWm2+fjCIxw+I4fnKCJrEsJthW3DUpMcpI="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/partitionmanager-26.08.3.tar.xz",
+    "hash": "sha256-v/BNr6+A3PqzSehKhbr42q6t6G2gXxCEgd8nyfNtw9k="
   },
   "picmi": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/picmi-26.08.2.tar.xz",
-    "hash": "sha256-HQZcrK/ZEFriSUHiW+B7vUspQU5aIyHccSkfKV/AMjE="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/picmi-26.08.3.tar.xz",
+    "hash": "sha256-ytYoM//Iq8XOBCDj32/zY2f4JR2ha55Hva9Xv18rfvI="
   },
   "pim-data-exporter": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/pim-data-exporter-26.08.2.tar.xz",
-    "hash": "sha256-1MfZlm5TzHMY0xz8tEfyK8Q/3UGG7wwrZiKaS56p5Lw="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/pim-data-exporter-26.08.3.tar.xz",
+    "hash": "sha256-vpm5Ad81Ax0P9rB4qmgcu0deqx30gqV0Sye6caGEhbo="
   },
   "pim-sieve-editor": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/pim-sieve-editor-26.08.2.tar.xz",
-    "hash": "sha256-9/JNTASW7kVlq8aCGjs1P31rfVmU8keCBCckPsr9VRw="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/pim-sieve-editor-26.08.3.tar.xz",
+    "hash": "sha256-qix7hNp3B5mATi3ICGOvIBfZL/JDy8zAcExmus1YENg="
   },
   "pimcommon": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/pimcommon-26.08.2.tar.xz",
-    "hash": "sha256-uTln4NGYiTtfz4qQ52rmPEZdhhPuG0UprJQlIWw28V4="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/pimcommon-26.08.3.tar.xz",
+    "hash": "sha256-dsdrZ4F3nZdA6znCg+cXl6i78eHDFOB9UAGfz6EG0uw="
   },
   "plasma-camera": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/plasma-camera-26.08.2.tar.xz",
-    "hash": "sha256-dz7r2zoJu5pXUOLF+NvdXogpij7fRY9K4qxBOJnkZUk="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/plasma-camera-26.08.3.tar.xz",
+    "hash": "sha256-L2fnWzxZc7476qrqTJpeEWWBO8bzUxG7nk/OUbEHmZY="
   },
   "plasma-phonebook": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/plasma-phonebook-26.08.2.tar.xz",
-    "hash": "sha256-hxdZUab4WowmlIE9lW4KrhuaBJQ/jmZ74b3YQ5IpLNU="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/plasma-phonebook-26.08.3.tar.xz",
+    "hash": "sha256-Ky/o11EpldxQoKo5XEVMvqaHU0VZ9o+TxhtOzvTMHeU="
   },
   "plasma-settings": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/plasma-settings-26.08.2.tar.xz",
-    "hash": "sha256-kvY1avXAbPdaPHIm3xqa2ApFbN4OxWHkfG7kUUaYgHU="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/plasma-settings-26.08.3.tar.xz",
+    "hash": "sha256-Fob6TRps1jfpAEgf2B7NRw0trK4Y2VXk7PmcxfEU0pU="
   },
   "plasmatube": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/plasmatube-26.08.2.tar.xz",
-    "hash": "sha256-HJUIkrCQmAQP0D1g0ToCmUfWR9Zi00ib/e5vLvML8W4="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/plasmatube-26.08.3.tar.xz",
+    "hash": "sha256-fzb7zMo3j1nDjTouiqIq4BciJpPv4MGcsZ+ZTlAImuk="
   },
   "poxml": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/poxml-26.08.2.tar.xz",
-    "hash": "sha256-dGKLtQyRazTD26UGHpTPTTe8GjcsVzg5VcHlz3LSLsE="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/poxml-26.08.3.tar.xz",
+    "hash": "sha256-8ES35ubweiEqHw9THOs81mMvoqhKbLUrnKeB9nqa01U="
   },
   "qmlkonsole": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/qmlkonsole-26.08.2.tar.xz",
-    "hash": "sha256-2jSpIaqjADXwQ13Lv36gG8TpmJvjG2jZUYwHZ2wni7Q="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/qmlkonsole-26.08.3.tar.xz",
+    "hash": "sha256-j8LDgXotPoKwmrwZsRGjzZAQnYzY/lFhxjeg19HksEM="
   },
   "qrca": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/qrca-26.08.2.tar.xz",
-    "hash": "sha256-UXsGf6J4GzrEN16CgylwbIJ3Bx5Z9weWAn8V3mhOOvM="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/qrca-26.08.3.tar.xz",
+    "hash": "sha256-poWGeA08pAWFWrn+kUeILB6/nkTW4qnRRQByJlzXD6A="
   },
   "rocs": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/rocs-26.08.2.tar.xz",
-    "hash": "sha256-Dx+eZBuH0Mhy1uFidvR+qfRra3ZEqIhIJR8mA7bv04Y="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/rocs-26.08.3.tar.xz",
+    "hash": "sha256-FZROOw4y5lSWUZ6JXlXXSXRW5BpG1aCPdQxd+TLh3VE="
   },
   "signon-kwallet-extension": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/signon-kwallet-extension-26.08.2.tar.xz",
-    "hash": "sha256-vFzSzHloPO4l5/itW0BeAElM/ryX9UPD4RhbjK8diPE="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/signon-kwallet-extension-26.08.3.tar.xz",
+    "hash": "sha256-6ACQCH7dx/gjrFZH4pAojokL1tI3Kq6qJP8Xzs0EgKk="
   },
   "skanlite": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/skanlite-26.08.2.tar.xz",
-    "hash": "sha256-V3iYNam8SI5+iyBOd6Y2z1MWZZIpQn41dlTIXCId9cI="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/skanlite-26.08.3.tar.xz",
+    "hash": "sha256-Aha9z1F+1e6eFwy7tdQxIDKUmXlolvTPwHQL9/NQgnA="
   },
   "skanpage": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/skanpage-26.08.2.tar.xz",
-    "hash": "sha256-HgbIQu53TeIaAncsW7ZGCIxt6XCvIumz6HknO2Fb/m4="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/skanpage-26.08.3.tar.xz",
+    "hash": "sha256-8sdTNJ+NnkkRTtA3YVuqtUlIpSjKf0ZPcwtwmeGajm8="
   },
   "skladnik": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/skladnik-26.08.2.tar.xz",
-    "hash": "sha256-K09b1+pODNeONyhe7CN5MNzm9kZpLb4nO5o3q2NWFK0="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/skladnik-26.08.3.tar.xz",
+    "hash": "sha256-j5wSojJbFlVYLuOSfKOJZlU9YnzShGEP/qta4CBgkH4="
   },
   "step": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/step-26.08.2.tar.xz",
-    "hash": "sha256-C7k3+i1fNPYYXwGR/i1W3XR1H2L5hGFD4z254wZSRwk="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/step-26.08.3.tar.xz",
+    "hash": "sha256-nSA1drhhTIQhC+g7Q/jRi6ckp/e4BbHj8Q8ciV8CiEQ="
   },
   "svgpart": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/svgpart-26.08.2.tar.xz",
-    "hash": "sha256-n2p6TZPnAhAs+cMD/t3IflTe7vZkK+Fl7H+xaBnbMho="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/svgpart-26.08.3.tar.xz",
+    "hash": "sha256-Qtmk2YM7lCjmk8B0SThEAG+DsbSObT8sP7QrpVvIsx0="
   },
   "sweeper": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/sweeper-26.08.2.tar.xz",
-    "hash": "sha256-+cFezf8UELc/A6XzhEMXLvPXbGhHfJ4eEd9fYfgXq+w="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/sweeper-26.08.3.tar.xz",
+    "hash": "sha256-SxXMrhwcOyCukS4DK5zepNeAHV4/1nEKAfrBxJc/zLg="
   },
   "telly-skout": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/telly-skout-26.08.2.tar.xz",
-    "hash": "sha256-l5fxPXqbs3tveWlelKdX0DiVozK7kRuFq7ENO221uw0="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/telly-skout-26.08.3.tar.xz",
+    "hash": "sha256-rT+PYf7icOnte5Nhrzu9s2JZxo2I6NUY1nDlunwP/gg="
   },
   "tokodon": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/tokodon-26.08.2.tar.xz",
-    "hash": "sha256-KNjjkv2Tx6j+WYIsB4lLScp2+9AEcfPKbOWYTRLb+yU="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/tokodon-26.08.3.tar.xz",
+    "hash": "sha256-estSYmnZKuwmUmqhgsGNIIAYjdyERK3bD/8mBv9DxSw="
   },
   "umbrello": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/umbrello-26.08.2.tar.xz",
-    "hash": "sha256-PsHn578Wf95RMTpwljXNlG/Sf7YufTJV8YRMdq+qCs8="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/umbrello-26.08.3.tar.xz",
+    "hash": "sha256-Y5X+4hEOtN5zyEqtESinxY5ImAZLwD1I84gSoPkL04o="
   },
   "yakuake": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/yakuake-26.08.2.tar.xz",
-    "hash": "sha256-fwzoYhjtE8Q+DNVEwRWDqXAJlZU8voZC2qPg1nWFujY="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/yakuake-26.08.3.tar.xz",
+    "hash": "sha256-FuDvA+hISyhBthYlCbOgACyb0s24a5xJc+RrEcGuxE0="
   },
   "zanshin": {
-    "version": "26.08.2",
-    "url": "mirror://kde/stable/release-service/26.08.2/src/zanshin-26.08.2.tar.xz",
-    "hash": "sha256-UUV+BdDkXemP/rub0fnHTEt+0p7pkXko3V0d3atnJEw="
+    "version": "26.08.3",
+    "url": "mirror://kde/stable/release-service/26.08.3/src/zanshin-26.08.3.tar.xz",
+    "hash": "sha256-1Nh1ZOHpcmIgTpWKwQtO4wKmBY4XtNdDtZzDabGqInk="
   }
 }
\ No newline at end of file
