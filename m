From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] velocity: 4.2.1-unstable-2026-09-29 -> 4.2.1-unstable-2026-10-07
Date: Fri, 16 Oct 2026 16:14:51 +0000
Message-ID: <574893.patch.9e92a9d3d5d4@nixpkgs.nixlore.dev>
In-Reply-To: <574893@nixpkgs.nixlore.dev>
References: <574893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574893/commits/9e92a9d3d5d40034c3cd77e7c4ae00f3d13ed620
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/velocity/deps.json   | 142 +++++++++++++--------------
 pkgs/by-name/ve/velocity/package.nix |   6 +-
 2 files changed, 74 insertions(+), 74 deletions(-)

diff --git a/pkgs/by-name/ve/velocity/deps.json b/pkgs/by-name/ve/velocity/deps.json
index db414bbcfa91..10410670321f 100644
--- a/pkgs/by-name/ve/velocity/deps.json
+++ b/pkgs/by-name/ve/velocity/deps.json
@@ -630,102 +630,102 @@
    "jar": "sha256-fx1ZEJLVFCtqqnz1n5TEx01X2+7wOy+CYpSfjza6xuM=",
    "pom": "sha256-JCgbY4MutO8QZOfd/b57eWquGr+IeYrb9NC5ZpurpKQ="
   },
-  "io/netty#netty-buffer/4.2.18.Final": {
-   "jar": "sha256-/fI20rdqqXEGhEAf2tff+d7FbkPaXTkXLJpVul8Us2A=",
-   "pom": "sha256-3p+oFHAT9N91wou6Aw/cYqSVqDMTFLMX79AnpR6rQ8k="
+  "io/netty#netty-buffer/4.2.19.Final": {
+   "jar": "sha256-hj8JtGz+fYOHLJSZCGuWgc2YeMMKMZ2fHzpoG7+wsS8=",
+   "pom": "sha256-Y6hhC3DQvIL8oB/iMYRdXEAQ5lljycev75lgMN/FviQ="
   },
-  "io/netty#netty-codec-base/4.2.18.Final": {
-   "jar": "sha256-fkYSvq17qIrG95CPpyL5CtaDXqllBcnkCy+TaGwfYfM=",
-   "pom": "sha256-7PI7EwlDASnwU+fgA24ymbasKUeWaytSxkj2BL+lNto="
+  "io/netty#netty-codec-base/4.2.19.Final": {
+   "jar": "sha256-VwLICXzIHpOd0S5bOawugfg3N8Mg9vTYhVNXeEL5zrY=",
+   "pom": "sha256-cIdzr5Z+A+DnNk2IZS/bCdL5r4s0Fp3HgIijvTb73S4="
   },
-  "io/netty#netty-codec-compression/4.2.18.Final": {
-   "jar": "sha256-nYpLmmoqFm7FpLvlGni09qcmRXxR2BSVdDx+fMufR2U=",
-   "pom": "sha256-IJcGIpJfWDjjsyyCPdxJXdWvBjyCnB4wQbZ5/aiV6KM="
+  "io/netty#netty-codec-compression/4.2.19.Final": {
+   "jar": "sha256-iTXFHHIXeArlbReMk4tQ6lcpseCIzzwlaGdOMxZlVUw=",
+   "pom": "sha256-rG9Yik7MEQsGvPzBPNxSmPNfy7yLKTWMOCxbWb5dHOE="
   },
-  "io/netty#netty-codec-haproxy/4.2.18.Final": {
-   "jar": "sha256-vwDUA4EKd/Ny9OGRavgcsdXz1LE2gnFvgh1HHR0t8Hc=",
-   "pom": "sha256-B1A3nRJrdqxaJehX0xXtB3ZkbqPTUZcwc8NjsxOWw94="
+  "io/netty#netty-codec-haproxy/4.2.19.Final": {
+   "jar": "sha256-qQUKJuNAGcIEq0DmrkTlVUM8fxFkqJkOu/49jtP5F9w=",
+   "pom": "sha256-hrHRiipDEAESWGyQHboFIeSXXaiT/RUkz2LpK1cLLzs="
   },
-  "io/netty#netty-codec-http/4.2.18.Final": {
-   "jar": "sha256-LVB2XrWFkc41FGxUygMqJXgI0hZdiYWoUixw6hRw6Nc=",
-   "pom": "sha256-qNroD18DyIS1yAi6tsb50e/uTHwp2y/K772B6zGvRfM="
+  "io/netty#netty-codec-http/4.2.19.Final": {
+   "jar": "sha256-fCiAmk9Sd0b7ziNp9axdX870XP6dohqj3Z0/a98Ay+A=",
+   "pom": "sha256-DKOiZ1EUkxNb2sY03/WlQlwKVAlb3g9MuWSJZgeuzyc="
   },
-  "io/netty#netty-codec-marshalling/4.2.18.Final": {
-   "jar": "sha256-7M+Dy70TGduHlCTEVZ1GXcQyUf4aj/dZxDILWtvPJrc=",
-   "pom": "sha256-Hg/T2LzJw+Odi2l1xz8ZsoIdNe0eICAiZSOI+sqFrec="
+  "io/netty#netty-codec-marshalling/4.2.19.Final": {
+   "jar": "sha256-WySXb9ox/VKoX7f3nypYZ6BBb2j3sDqdbqBispWdUPc=",
+   "pom": "sha256-OdFeetiDrk0+nPyLYuGZA5rmNqj64EGmT8q/0qaZJys="
   },
-  "io/netty#netty-codec-protobuf/4.2.18.Final": {
-   "jar": "sha256-G8rt0NqU+FeUd/CEjpEMJKztix7Xw+G/8W1W/QIptRY=",
-   "pom": "sha256-yG/UZ8Cc/mxIx5R5zgCaR35stKlqrSym4OtaOwpt7Bw="
+  "io/netty#netty-codec-protobuf/4.2.19.Final": {
+   "jar": "sha256-9NEMUfkjfUz/54l43uLSRzwOrNsCHwwEoMxPEj4B8V0=",
+   "pom": "sha256-uw+9DrPGMyBcwgJMvszTodchsLdnBlQPZN/jJ2iSPbg="
   },
-  "io/netty#netty-codec/4.2.18.Final": {
-   "jar": "sha256-Q5ZF61Bh+PUPvyevrM45TkzsxNNz4fejhIN+RmHV9DA=",
-   "pom": "sha256-F8SnaZ/CoTtwpcKbIYYcesA72CaJqChjODzH6MDNDic="
+  "io/netty#netty-codec/4.2.19.Final": {
+   "jar": "sha256-nal4NXUiiV7WFB4UyB93YXMgb2zdcukrY3xg5uYkc1s=",
+   "pom": "sha256-xZFmYEIFlGSu6hz7W41JICNzpY4bqpVAXtizGOpesRA="
   },
-  "io/netty#netty-common/4.2.18.Final": {
-   "jar": "sha256-XZfK5WaWhYcjOWmO/hP3T+PNstzNs2ljsjUr2VrPcHA=",
-   "pom": "sha256-2HGU+APhvchLuNWpgqKLV7mdodbnHswXL1LkzQDkaRQ="
+  "io/netty#netty-common/4.2.19.Final": {
+   "jar": "sha256-Ivp0dh9uNcjIiXLzXPZWZFZrki3XPTQkUo6Xw0J4+nk=",
+   "pom": "sha256-Tkt79f+pfy3Z8CVsC4GjcpkCh0qFjbbTqJ4LKfqKZ+k="
   },
-  "io/netty#netty-handler/4.2.18.Final": {
-   "jar": "sha256-bVoI2d1tfQIRIC4i27FimyOmJVAzXH6AiS2h1MsRVUA=",
-   "pom": "sha256-9IDdCtarzopOxk1ZC8fy+mfw+0vKGPgRpU+kkRdvLd0="
+  "io/netty#netty-handler/4.2.19.Final": {
+   "jar": "sha256-i0ac8j3fIbqEKR9N/0cNIneijerJXnCEsP8s6FPlgnY=",
+   "pom": "sha256-6MHIMqUWS3NHAionnlbhtpOa3afpY7kWE+iQTc/BQJg="
   },
-  "io/netty#netty-parent/4.2.18.Final": {
-   "pom": "sha256-6rqKAefae5E+rLkVj5UprByCj5LO68W8El3akT2TaFU="
+  "io/netty#netty-parent/4.2.19.Final": {
+   "pom": "sha256-E8zOO3jnHRDxJk1ipjNnahqnF8m9GaAfHbNrC3KqU4I="
   },
-  "io/netty#netty-resolver/4.2.18.Final": {
-   "jar": "sha256-aDc+xUTPdpuhe/LvRVFm2Y8sJg3/U27fNe9XBnqcFV8=",
-   "pom": "sha256-2HlY2fXiteYiI/jHr3mHC5a5HryPt3uEZDKYn8txr3g="
+  "io/netty#netty-resolver/4.2.19.Final": {
+   "jar": "sha256-Pe1HU2+us8TFRKhIcdgvRhURWJr7KokqGAykJfKBNj4=",
+   "pom": "sha256-q65UqL5HAoGFpz2rK0FReff7NZ158kS7DotryIwxu9c="
   },
-  "io/netty#netty-transport-classes-epoll/4.2.18.Final": {
-   "jar": "sha256-NnfKmY89t0nT/bD7GxZ0+YCfT76PgZo0b0hY37FsTZU=",
-   "pom": "sha256-bRaWFnshlyVeP8cVFK9HKo0C6Xeje8MmCzTNrO5aaPg="
+  "io/netty#netty-transport-classes-epoll/4.2.19.Final": {
+   "jar": "sha256-TZa6jdmKzpmPaue/5Trp5YG9kq0vfr5b2ZTRokMG234=",
+   "pom": "sha256-+fyN+8JxXy86AoL1ssm9kbjF38K+w/PwsKZZBMcLAh4="
   },
-  "io/netty#netty-transport-classes-io_uring/4.2.18.Final": {
-   "jar": "sha256-4ngg/maea18ZxOnQrNAUKvvicZx/Y4DmvuNX0NucWiY=",
-   "pom": "sha256-UeR3zqAN/oM7X3ZVC1aijHDyvFzNrifnMS9Rk5tJqyw="
+  "io/netty#netty-transport-classes-io_uring/4.2.19.Final": {
+   "jar": "sha256-fBU6xOAznhmiGxaRN1DY9a42DjruoFgw7+jgDm1Gl50=",
+   "pom": "sha256-MfX6R/7Tvqd9hy6F+9Kn4DLq9DUH9x9esawag5jYfvg="
   },
-  "io/netty#netty-transport-classes-kqueue/4.2.18.Final": {
-   "jar": "sha256-vkjuW4ojKKH08hYCcDRBdWEt2VZ3h3J94Nuuy2lL61E=",
-   "pom": "sha256-Agz+nU260YBCzUrRcnO0y5xTdImE4hopdqzD45qpsJo="
+  "io/netty#netty-transport-classes-kqueue/4.2.19.Final": {
+   "jar": "sha256-4d7LW/aaRRGN2Lf6esgVRiJ1xQVfdZWbeo1Tgxlrmuk=",
+   "pom": "sha256-Yz/YxWhA1/mgN+5FuwWeIq0I0tseEDiewV0CnbIgLtw="
   },
-  "io/netty#netty-transport-native-epoll/4.2.18.Final": {
-   "jar": "sha256-Fe+7Js3nUem6tmnMUtpekJ9BYm+eBDeOLEzWEgLRNZ4=",
-   "pom": "sha256-UXLTplsVBNORKor4wEr3yte+9nALuIvJe/NK7vKJ3es="
+  "io/netty#netty-transport-native-epoll/4.2.19.Final": {
+   "jar": "sha256-zPb1WtKvFhHrC0Xidx6Z78hFD3JGa++JtPAKvpninJc=",
+   "pom": "sha256-TVJ1HZhh57A7tncE5yXw/GpTPdMDnzWFHiJrVO6CGhA="
   },
-  "io/netty#netty-transport-native-epoll/4.2.18.Final/linux-aarch_64": {
-   "jar": "sha256-VC7ENrO8Xtbu2UZXPOCtLId2UXutuUmBfQbHKUudAj4="
+  "io/netty#netty-transport-native-epoll/4.2.19.Final/linux-aarch_64": {
+   "jar": "sha256-4+aUEiQ/KJQtrC0XcuW+cjAswBI/1Yox81fh7vnSv6U="
   },
-  "io/netty#netty-transport-native-epoll/4.2.18.Final/linux-x86_64": {
-   "jar": "sha256-MqNAlxGC2QHOpRNYhUnPrcOSu3NC+TA3mm402FOjMfA="
+  "io/netty#netty-transport-native-epoll/4.2.19.Final/linux-x86_64": {
+   "jar": "sha256-PdAVMvNFQGdsngFT+WpEx4pz8rARjvRssUJH5RLd52s="
   },
-  "io/netty#netty-transport-native-io_uring/4.2.18.Final": {
-   "jar": "sha256-9CqQ7emhaGCkHmDJkp1sgVm+iozloNxqgPXYQJSRFdQ=",
-   "pom": "sha256-JPud/u4vCmPeq7wY0vWXRMOphmPlaD7725uozs+sbo8="
+  "io/netty#netty-transport-native-io_uring/4.2.19.Final": {
+   "jar": "sha256-IQzAbU7x19zkZ/w8xnMex6xdPm/8S2FjwtPYxfGDOhg=",
+   "pom": "sha256-HYSoEwdWu6cZBWHc58Ied/BPVmaxunV78IxPN9/NrLs="
   },
-  "io/netty#netty-transport-native-io_uring/4.2.18.Final/linux-aarch_64": {
-   "jar": "sha256-Lyy/Om3JlrS5VdpCsMaSq8pN/JPHvVsJ/u5UyU5Is5E="
+  "io/netty#netty-transport-native-io_uring/4.2.19.Final/linux-aarch_64": {
+   "jar": "sha256-RgI0dpzen9KYY0060KrP3dqtOHKZ8+i4ztg3fFcB7kE="
   },
-  "io/netty#netty-transport-native-io_uring/4.2.18.Final/linux-x86_64": {
-   "jar": "sha256-06jx3hjJELYpLb8hh9tgk7Jh6KdghtoOz88d7X6agKM="
+  "io/netty#netty-transport-native-io_uring/4.2.19.Final/linux-x86_64": {
+   "jar": "sha256-aN6JW7gidFd9eFsNftfJXJ8JFXpc7BOf4OLK+jcY6eI="
   },
-  "io/netty#netty-transport-native-kqueue/4.2.18.Final": {
-   "jar": "sha256-TuZRzaxJrtrELQ0i5ybLSlePDAIob8BBFT7FiSXKyBg=",
-   "pom": "sha256-sDuJCtq1olhtDThQNSIh8RWqikhgBfUKKHh46WNoiPk="
+  "io/netty#netty-transport-native-kqueue/4.2.19.Final": {
+   "jar": "sha256-7Zu/tN8ITNcHkWFzwhrdL24mxhHwWw7iwRDArLz/Ivk=",
+   "pom": "sha256-F6/U11aYpiFCkPvOVbSEO0+OTh4DEscLNkZsD6ZxLFo="
   },
-  "io/netty#netty-transport-native-kqueue/4.2.18.Final/osx-aarch_64": {
-   "jar": "sha256-fgq3bzk1ygNqf7GdNIIbjSLGn711oi1LNE/WVmjSMTE="
+  "io/netty#netty-transport-native-kqueue/4.2.19.Final/osx-aarch_64": {
+   "jar": "sha256-tPNawg7SMQCvNk5c6JWmLIlAp1XsyNLxVWLb7PqFiPI="
   },
-  "io/netty#netty-transport-native-kqueue/4.2.18.Final/osx-x86_64": {
-   "jar": "sha256-rQqEK8n4Bk3sbuPCZODyQTHr5pDpdXYWxHAEkJVtfx8="
+  "io/netty#netty-transport-native-kqueue/4.2.19.Final/osx-x86_64": {
+   "jar": "sha256-qZlnFcDUPDXZSO4z5gzsl4Pja9oW/tdOAdM9TUCJ9/0="
   },
-  "io/netty#netty-transport-native-unix-common/4.2.18.Final": {
-   "jar": "sha256-ytpwI9CRNq8ShRHKlEIdadyE0PH2TJ4fEnoScbtikyo=",
-   "pom": "sha256-st/wNcZHlfOvG/5PxZ6tJzjge7lLKEOWyMF/CtP7Nd4="
+  "io/netty#netty-transport-native-unix-common/4.2.19.Final": {
+   "jar": "sha256-NB6RuOaea32Sw1PIRf/ZHzTpIbcYYlTBdqZMcImz5yE=",
+   "pom": "sha256-PHFJDrcD2CzDMKXenPy38l1pxtLzI15k0QvBZJyFZgQ="
   },
-  "io/netty#netty-transport/4.2.18.Final": {
-   "jar": "sha256-6sTxIGjbRInmDGUg+tZj5dhy8ENqfGQaqeCNtkmUeGM=",
-   "pom": "sha256-KEn1fDOvTXdWArsWH60nvwL7XLqS43p67bXr3lRIBHA="
+  "io/netty#netty-transport/4.2.19.Final": {
+   "jar": "sha256-2C1OIARWuMXYoWR6NyRgP4Bhbls1ua2m56INBI8XUHU=",
+   "pom": "sha256-SLydtxxJ7Y/qFnnS09vqe6T/Yc0JcuXh6hFZAuu/pKI="
   },
   "it/unimi/dsi#fastutil/8.5.19": {
    "jar": "sha256-x2emvct8tS/hMVyh9IkTiadeY7KhWmYphl13QN06jPI=",
diff --git a/pkgs/by-name/ve/velocity/package.nix b/pkgs/by-name/ve/velocity/package.nix
index 19e40ad447c8..a50b3193a630 100644
--- a/pkgs/by-name/ve/velocity/package.nix
+++ b/pkgs/by-name/ve/velocity/package.nix
@@ -32,13 +32,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "velocity";
-  version = "4.2.1-unstable-2026-09-29";
+  version = "4.2.1-unstable-2026-10-07";
 
   src = fetchFromGitHub {
     owner = "PaperMC";
     repo = "Velocity";
-    rev = "7fc49913145fc6195db95995eb622bf9f5592876";
-    hash = "sha256-jfq79ikpx2Lw+wJrMmJj+NhG4ARy5PtfHdT8SwoXNSY=";
+    rev = "5e641c6533db6b75a236b5ae79f76e27ad3169a8";
+    hash = "sha256-tYFnWIdGHidgHP+RRfauCHWLn+OJg8KCGUhuXcTQ+Jo=";
   };
 
   nativeBuildInputs = [
