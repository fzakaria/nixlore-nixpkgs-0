From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] velocity: 4.3.2-unstable-2026-10-28 -> 4.3.2-unstable-2026-11-03
Date: Mon, 09 Nov 2026 22:23:07 +0000
Message-ID: <585736.patch.21f05e68538c@nixpkgs.nixlore.dev>
In-Reply-To: <585736@nixpkgs.nixlore.dev>
References: <585736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585736/commits/21f05e68538c8bf560ff56fa296b4bc6e99f744b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/velocity/deps.json   | 142 +++++++++++++--------------
 pkgs/by-name/ve/velocity/package.nix |   6 +-
 2 files changed, 74 insertions(+), 74 deletions(-)

diff --git a/pkgs/by-name/ve/velocity/deps.json b/pkgs/by-name/ve/velocity/deps.json
index 31fe552ca2f0..ed2052c0c98a 100644
--- a/pkgs/by-name/ve/velocity/deps.json
+++ b/pkgs/by-name/ve/velocity/deps.json
@@ -645,102 +645,102 @@
    "jar": "sha256-fx1ZEJLVFCtqqnz1n5TEx01X2+7wOy+CYpSfjza6xuM=",
    "pom": "sha256-JCgbY4MutO8QZOfd/b57eWquGr+IeYrb9NC5ZpurpKQ="
   },
-  "io/netty#netty-buffer/4.2.19.Final": {
-   "jar": "sha256-hj8JtGz+fYOHLJSZCGuWgc2YeMMKMZ2fHzpoG7+wsS8=",
-   "pom": "sha256-Y6hhC3DQvIL8oB/iMYRdXEAQ5lljycev75lgMN/FviQ="
+  "io/netty#netty-buffer/4.2.20.Final": {
+   "jar": "sha256-eUE2/GvnjkSihsKxQgoYLhNcbQbrjDlwMMFVHuUKzM0=",
+   "pom": "sha256-qk6Ci8fJElWe5m947n8ew3+mnolVQuofqRcC37LFiYM="
   },
-  "io/netty#netty-codec-base/4.2.19.Final": {
-   "jar": "sha256-VwLICXzIHpOd0S5bOawugfg3N8Mg9vTYhVNXeEL5zrY=",
-   "pom": "sha256-cIdzr5Z+A+DnNk2IZS/bCdL5r4s0Fp3HgIijvTb73S4="
+  "io/netty#netty-codec-base/4.2.20.Final": {
+   "jar": "sha256-WmbaJrhtfuzt2eDY/g4i7xczu/hz5HbLm4YK++0iIQw=",
+   "pom": "sha256-HvxTNHNJwEgKvNTrDE2ZsQlsgnKnJExad7u6eUnOJTw="
   },
-  "io/netty#netty-codec-compression/4.2.19.Final": {
-   "jar": "sha256-iTXFHHIXeArlbReMk4tQ6lcpseCIzzwlaGdOMxZlVUw=",
-   "pom": "sha256-rG9Yik7MEQsGvPzBPNxSmPNfy7yLKTWMOCxbWb5dHOE="
+  "io/netty#netty-codec-compression/4.2.20.Final": {
+   "jar": "sha256-frrkrIDAHi0nnQ5Q03e82vDPjy9leX4FeK/IEKZqtX0=",
+   "pom": "sha256-AqyGfdhAELR0gXIood3+ulPjPQk8roZqv1fVdh5LYec="
   },
-  "io/netty#netty-codec-haproxy/4.2.19.Final": {
-   "jar": "sha256-qQUKJuNAGcIEq0DmrkTlVUM8fxFkqJkOu/49jtP5F9w=",
-   "pom": "sha256-hrHRiipDEAESWGyQHboFIeSXXaiT/RUkz2LpK1cLLzs="
+  "io/netty#netty-codec-haproxy/4.2.20.Final": {
+   "jar": "sha256-fDnruxKgZpdWlX6E+ajGDORXK4jrc5pSteh98JmgiRs=",
+   "pom": "sha256-oAivT/KkzXhH+RGyWPfYrg1kqNi41Gk3adb+bi+9fqo="
   },
-  "io/netty#netty-codec-http/4.2.19.Final": {
-   "jar": "sha256-fCiAmk9Sd0b7ziNp9axdX870XP6dohqj3Z0/a98Ay+A=",
-   "pom": "sha256-DKOiZ1EUkxNb2sY03/WlQlwKVAlb3g9MuWSJZgeuzyc="
+  "io/netty#netty-codec-http/4.2.20.Final": {
+   "jar": "sha256-0IsNRzxIxh67K8TRRREfoXd4Mq7k0r4QJIkekE426vU=",
+   "pom": "sha256-Bze7XTARrVs4g5mnk5kKcodn3mt41BgS3cNl+xIP1rs="
   },
-  "io/netty#netty-codec-marshalling/4.2.19.Final": {
-   "jar": "sha256-WySXb9ox/VKoX7f3nypYZ6BBb2j3sDqdbqBispWdUPc=",
-   "pom": "sha256-OdFeetiDrk0+nPyLYuGZA5rmNqj64EGmT8q/0qaZJys="
+  "io/netty#netty-codec-marshalling/4.2.20.Final": {
+   "jar": "sha256-Sc6z9PKffymprLsxsTSxyIbY+4QyeNjatTC/g81t/Q0=",
+   "pom": "sha256-13ycArTM2o9pRp9okQovDyOVwXCWui35qskxBp/aDLE="
   },
-  "io/netty#netty-codec-protobuf/4.2.19.Final": {
-   "jar": "sha256-9NEMUfkjfUz/54l43uLSRzwOrNsCHwwEoMxPEj4B8V0=",
-   "pom": "sha256-uw+9DrPGMyBcwgJMvszTodchsLdnBlQPZN/jJ2iSPbg="
+  "io/netty#netty-codec-protobuf/4.2.20.Final": {
+   "jar": "sha256-3Jldz8hByFk8SCYE04qrD6QU6afI6kncNuvxiAZKZHA=",
+   "pom": "sha256-w3X1fCck1BYwnx+tlelqQncXQOLLNftunEXcdNPLCLE="
   },
-  "io/netty#netty-codec/4.2.19.Final": {
-   "jar": "sha256-nal4NXUiiV7WFB4UyB93YXMgb2zdcukrY3xg5uYkc1s=",
-   "pom": "sha256-xZFmYEIFlGSu6hz7W41JICNzpY4bqpVAXtizGOpesRA="
+  "io/netty#netty-codec/4.2.20.Final": {
+   "jar": "sha256-9mFtfCbGGYx/o9lOIKGg0X6O+fwkM955L0AJzziwDBU=",
+   "pom": "sha256-OMPvVrQBlhSUTVxRrX6LvQXISfwl9g24bTACrLgX4OU="
   },
-  "io/netty#netty-common/4.2.19.Final": {
-   "jar": "sha256-Ivp0dh9uNcjIiXLzXPZWZFZrki3XPTQkUo6Xw0J4+nk=",
-   "pom": "sha256-Tkt79f+pfy3Z8CVsC4GjcpkCh0qFjbbTqJ4LKfqKZ+k="
+  "io/netty#netty-common/4.2.20.Final": {
+   "jar": "sha256-WAf+9+thm8Cl0cDmyDGZ6pvKhQMgOj63PP3M7C0hV0M=",
+   "pom": "sha256-zG6VlcyFiD/kaBOO5hZB+ipzJp5sMk3M5GTEKjsnHJc="
   },
-  "io/netty#netty-handler/4.2.19.Final": {
-   "jar": "sha256-i0ac8j3fIbqEKR9N/0cNIneijerJXnCEsP8s6FPlgnY=",
-   "pom": "sha256-6MHIMqUWS3NHAionnlbhtpOa3afpY7kWE+iQTc/BQJg="
+  "io/netty#netty-handler/4.2.20.Final": {
+   "jar": "sha256-IR27ugdCmARrN/hBrZyontkZaPa56XQAyZq05hd7H5Y=",
+   "pom": "sha256-sC7+BtbgvflR33Rq0Q8CFtcnAPVzlvHBZ8B9MRiH4Ks="
   },
-  "io/netty#netty-parent/4.2.19.Final": {
-   "pom": "sha256-E8zOO3jnHRDxJk1ipjNnahqnF8m9GaAfHbNrC3KqU4I="
+  "io/netty#netty-parent/4.2.20.Final": {
+   "pom": "sha256-lSS6vzD0vd1Ui9ULAPiSUtuDELrfU/xc/djfgeq/WeA="
   },
-  "io/netty#netty-resolver/4.2.19.Final": {
-   "jar": "sha256-Pe1HU2+us8TFRKhIcdgvRhURWJr7KokqGAykJfKBNj4=",
-   "pom": "sha256-q65UqL5HAoGFpz2rK0FReff7NZ158kS7DotryIwxu9c="
+  "io/netty#netty-resolver/4.2.20.Final": {
+   "jar": "sha256-y3pgJ+TzZvso3Op+H3CIyha9I8LMOOjd/ax3p3vRRNw=",
+   "pom": "sha256-FORPRvINvDB7PKqfiQAptQBZiEJbOQ8dX7OD50TZMZQ="
   },
-  "io/netty#netty-transport-classes-epoll/4.2.19.Final": {
-   "jar": "sha256-TZa6jdmKzpmPaue/5Trp5YG9kq0vfr5b2ZTRokMG234=",
-   "pom": "sha256-+fyN+8JxXy86AoL1ssm9kbjF38K+w/PwsKZZBMcLAh4="
+  "io/netty#netty-transport-classes-epoll/4.2.20.Final": {
+   "jar": "sha256-gUQ4+ZC+Tt25l/S+5nYX4ZurhVTZ7ix72MnIrblwv2k=",
+   "pom": "sha256-K08HQfecY/ERmQzZAqZLwmbSuMWxM1txtIY0Gjk1Mug="
   },
-  "io/netty#netty-transport-classes-io_uring/4.2.19.Final": {
-   "jar": "sha256-fBU6xOAznhmiGxaRN1DY9a42DjruoFgw7+jgDm1Gl50=",
-   "pom": "sha256-MfX6R/7Tvqd9hy6F+9Kn4DLq9DUH9x9esawag5jYfvg="
+  "io/netty#netty-transport-classes-io_uring/4.2.20.Final": {
+   "jar": "sha256-m0fRmnw5q+6vMJHDjA4dfeCpQKDjn6euUt7/8PM7gjI=",
+   "pom": "sha256-eu2e+isiXjHqQM5qNLw0MugvrgjsJSvZl+XQ2rbKPuQ="
   },
-  "io/netty#netty-transport-classes-kqueue/4.2.19.Final": {
-   "jar": "sha256-4d7LW/aaRRGN2Lf6esgVRiJ1xQVfdZWbeo1Tgxlrmuk=",
-   "pom": "sha256-Yz/YxWhA1/mgN+5FuwWeIq0I0tseEDiewV0CnbIgLtw="
+  "io/netty#netty-transport-classes-kqueue/4.2.20.Final": {
+   "jar": "sha256-Yr5hUd+4p2o5AuLwt85BBILpEBXo7NyJ7p4JRMMM9us=",
+   "pom": "sha256-2u9OVwl2h5JV6tyiEs/ovkjSbe6lQz7MkR5pbfIVXwY="
   },
-  "io/netty#netty-transport-native-epoll/4.2.19.Final": {
-   "jar": "sha256-zPb1WtKvFhHrC0Xidx6Z78hFD3JGa++JtPAKvpninJc=",
-   "pom": "sha256-TVJ1HZhh57A7tncE5yXw/GpTPdMDnzWFHiJrVO6CGhA="
+  "io/netty#netty-transport-native-epoll/4.2.20.Final": {
+   "jar": "sha256-inCA7MSlToGl3L/dN1sOr4jkIwKOu9ZAmvS6N2+nlhg=",
+   "pom": "sha256-39PqulpAyUKprGXPA4D8J4jK74rrC/pY4nxslf8UUKo="
   },
-  "io/netty#netty-transport-native-epoll/4.2.19.Final/linux-aarch_64": {
-   "jar": "sha256-4+aUEiQ/KJQtrC0XcuW+cjAswBI/1Yox81fh7vnSv6U="
+  "io/netty#netty-transport-native-epoll/4.2.20.Final/linux-aarch_64": {
+   "jar": "sha256-GTGLHRYdfwkW4s0hhNWnuqHdtPXHoLA+KIFnj5GZM70="
   },
-  "io/netty#netty-transport-native-epoll/4.2.19.Final/linux-x86_64": {
-   "jar": "sha256-PdAVMvNFQGdsngFT+WpEx4pz8rARjvRssUJH5RLd52s="
+  "io/netty#netty-transport-native-epoll/4.2.20.Final/linux-x86_64": {
+   "jar": "sha256-PxPV/FuW0aAiCcAIK+hLQwhzbairz/GChfu+86MzFDo="
   },
-  "io/netty#netty-transport-native-io_uring/4.2.19.Final": {
-   "jar": "sha256-IQzAbU7x19zkZ/w8xnMex6xdPm/8S2FjwtPYxfGDOhg=",
-   "pom": "sha256-HYSoEwdWu6cZBWHc58Ied/BPVmaxunV78IxPN9/NrLs="
+  "io/netty#netty-transport-native-io_uring/4.2.20.Final": {
+   "jar": "sha256-Z4H6qt1LBHPsJ/o1/DscXvhsiq6SiknOCi6NAzMdK4k=",
+   "pom": "sha256-O0yh+bpRcolITk/x3vvRIVIT9qZPpkAeOdMAbEYzUSs="
   },
-  "io/netty#netty-transport-native-io_uring/4.2.19.Final/linux-aarch_64": {
-   "jar": "sha256-RgI0dpzen9KYY0060KrP3dqtOHKZ8+i4ztg3fFcB7kE="
+  "io/netty#netty-transport-native-io_uring/4.2.20.Final/linux-aarch_64": {
+   "jar": "sha256-JlVTlwX71g7SwEQvsAyMuiXrmPEC3dXxm7YP6TuSdlQ="
   },
-  "io/netty#netty-transport-native-io_uring/4.2.19.Final/linux-x86_64": {
-   "jar": "sha256-aN6JW7gidFd9eFsNftfJXJ8JFXpc7BOf4OLK+jcY6eI="
+  "io/netty#netty-transport-native-io_uring/4.2.20.Final/linux-x86_64": {
+   "jar": "sha256-7CJATwJg11znsbSjubYaFHJnHMa0Q5nEJSnPtC4fYT8="
   },
-  "io/netty#netty-transport-native-kqueue/4.2.19.Final": {
-   "jar": "sha256-7Zu/tN8ITNcHkWFzwhrdL24mxhHwWw7iwRDArLz/Ivk=",
-   "pom": "sha256-F6/U11aYpiFCkPvOVbSEO0+OTh4DEscLNkZsD6ZxLFo="
+  "io/netty#netty-transport-native-kqueue/4.2.20.Final": {
+   "jar": "sha256-yQSni8RnRNnXG2ZSghEs3odnQFcPVCZ9cu9ArmUuuOc=",
+   "pom": "sha256-A8d4uVoZM11kbrrK2cB4wlTmshiFAF6M9Z9RFHoOT74="
   },
-  "io/netty#netty-transport-native-kqueue/4.2.19.Final/osx-aarch_64": {
-   "jar": "sha256-tPNawg7SMQCvNk5c6JWmLIlAp1XsyNLxVWLb7PqFiPI="
+  "io/netty#netty-transport-native-kqueue/4.2.20.Final/osx-aarch_64": {
+   "jar": "sha256-pZMJIPmuQXqv36GbZcO2VzJqf3/Ei5/CfgcqV0s27F0="
   },
-  "io/netty#netty-transport-native-kqueue/4.2.19.Final/osx-x86_64": {
-   "jar": "sha256-qZlnFcDUPDXZSO4z5gzsl4Pja9oW/tdOAdM9TUCJ9/0="
+  "io/netty#netty-transport-native-kqueue/4.2.20.Final/osx-x86_64": {
+   "jar": "sha256-BTFDx3sQ+n2Q7HapKwzUkExnCN9s5IVS71FHXkdGNeU="
   },
-  "io/netty#netty-transport-native-unix-common/4.2.19.Final": {
-   "jar": "sha256-NB6RuOaea32Sw1PIRf/ZHzTpIbcYYlTBdqZMcImz5yE=",
-   "pom": "sha256-PHFJDrcD2CzDMKXenPy38l1pxtLzI15k0QvBZJyFZgQ="
+  "io/netty#netty-transport-native-unix-common/4.2.20.Final": {
+   "jar": "sha256-b2ANXL08455QaA3mawDX5qllLax9CKWwIhAdcXy3+1I=",
+   "pom": "sha256-3K9DIoeXVCPJ+W/s44einOheNg/E+oQ9jaG30oxP3yQ="
   },
-  "io/netty#netty-transport/4.2.19.Final": {
-   "jar": "sha256-2C1OIARWuMXYoWR6NyRgP4Bhbls1ua2m56INBI8XUHU=",
-   "pom": "sha256-SLydtxxJ7Y/qFnnS09vqe6T/Yc0JcuXh6hFZAuu/pKI="
+  "io/netty#netty-transport/4.2.20.Final": {
+   "jar": "sha256-/08fgVjHFMG0he8QzyRW+9PBspMCVrcCh6633DrZR4M=",
+   "pom": "sha256-+xDrOkMot0XmgJzHR6GG8V0X1U94NBd0epK7BE+Wy+w="
   },
   "it/unimi/dsi#fastutil/8.5.19": {
    "jar": "sha256-x2emvct8tS/hMVyh9IkTiadeY7KhWmYphl13QN06jPI=",
diff --git a/pkgs/by-name/ve/velocity/package.nix b/pkgs/by-name/ve/velocity/package.nix
index 9515f93063fb..c11931971c1d 100644
--- a/pkgs/by-name/ve/velocity/package.nix
+++ b/pkgs/by-name/ve/velocity/package.nix
@@ -32,13 +32,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "velocity";
-  version = "4.3.2-unstable-2026-10-28";
+  version = "4.3.2-unstable-2026-11-03";
 
   src = fetchFromGitHub {
     owner = "PaperMC";
     repo = "Velocity";
-    rev = "ed4c46ef43e7d93db0f69522a354a39412c66117";
-    hash = "sha256-KS/Fx96+IBtwvso7vdvWwIX++TS9MStxLd8UoGMSY9k=";
+    rev = "c80f44fbaa598538414d63f0f89795a47e3c10eb";
+    hash = "sha256-mW0nnv65JNTMAtXgGTseZufpMlrw+MtNb6PTNlUtTes=";
   };
 
   nativeBuildInputs = [
