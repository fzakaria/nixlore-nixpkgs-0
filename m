From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages: Frameworks 6.17.0 -> 6.18.0
Date: Sat, 13 Sep 2025 10:06:50 +0000
Message-ID: <442581.patch.1c42d46a95db@nixpkgs.nixlore.dev>
In-Reply-To: <442581@nixpkgs.nixlore.dev>
References: <442581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442581/commits/1c42d46a95dba90f21b5206ccc5d45cda254f061
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/generated/sources/frameworks.json | 432 ++++++++++-----------
 1 file changed, 216 insertions(+), 216 deletions(-)

diff --git a/pkgs/kde/generated/sources/frameworks.json b/pkgs/kde/generated/sources/frameworks.json
index 4ebf185b40a5..83acf6a73c42 100644
--- a/pkgs/kde/generated/sources/frameworks.json
+++ b/pkgs/kde/generated/sources/frameworks.json
@@ -1,362 +1,362 @@
 {
   "attica": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/attica-6.17.0.tar.xz",
-    "hash": "sha256-L6tKLTLpj2JGW4G9puQW/3+pnWqklMSyYfh3J1j2txo="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/attica-6.18.0.tar.xz",
+    "hash": "sha256-6ysr4zzINRLHevJVn8r3/FitGRq7gs9AsXsunoQA4zY="
   },
   "baloo": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/baloo-6.17.0.tar.xz",
-    "hash": "sha256-IarD6V6gld8Cm74L1WY6o5ioiU6cMep/q7XNC5hIVEo="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/baloo-6.18.0.tar.xz",
+    "hash": "sha256-aAsB7Xx4m37w7o8U+v+vLovfh6VqJusqb5WkcuVjCQM="
   },
   "bluez-qt": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/bluez-qt-6.17.0.tar.xz",
-    "hash": "sha256-c25rDDFYl8XqhEVE/u71L9HplI7E/yTyxSxf1xig5l0="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/bluez-qt-6.18.0.tar.xz",
+    "hash": "sha256-k0CEkHWnqj/p8h4tK4OJYsCuhO36FqS0zxf0AiMFzrM="
   },
   "breeze-icons": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/breeze-icons-6.17.0.tar.xz",
-    "hash": "sha256-T/x1iG6aFKKgLaSHFgC4wLWkB1a46Zy+z7UVaW2Tw7g="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/breeze-icons-6.18.0.tar.xz",
+    "hash": "sha256-R5bE7mBZp3etjZVKRYToH99QR6lKeYj8N0BSxCe8C2A="
   },
   "extra-cmake-modules": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/extra-cmake-modules-6.17.0.tar.xz",
-    "hash": "sha256-3+yxfQI49N4d00hbkqZgYTfUqcZ7nkzkBAf+DyrsCkA="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/extra-cmake-modules-6.18.0.tar.xz",
+    "hash": "sha256-stIiLP5azlAsYL2Kd6ebwCMPSM7oMmXIncwmGLlg4pM="
   },
   "frameworkintegration": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/frameworkintegration-6.17.0.tar.xz",
-    "hash": "sha256-nZ4BH6ydmWfZTEPtKiE9hRJjgF4dtdrQjYEv4/DmrRI="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/frameworkintegration-6.18.0.tar.xz",
+    "hash": "sha256-zFM2+O0Z2gYfdm1IVNdunNQkrECCy0TftOfPE2rqtFQ="
   },
   "kapidox": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/kapidox-6.17.0.tar.xz",
-    "hash": "sha256-p6PCwgnPX4EK9IJko2HlJtuskfF5wsAgj6AtxBb58NI="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/kapidox-6.18.0.tar.xz",
+    "hash": "sha256-2184y3MtbUutE0jiz3iS6MepAYurAMha3WMVB/S4Z38="
   },
   "karchive": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/karchive-6.17.0.tar.xz",
-    "hash": "sha256-YGR8JGRqQ/Z96vN+ICRt+dN5+j91E/6FNqHfozCGW0A="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/karchive-6.18.0.tar.xz",
+    "hash": "sha256-+iT3A6p5nk/1ucwuSmKHRZEuv8yfDGu22SEG/54C4m8="
   },
   "kauth": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/kauth-6.17.0.tar.xz",
-    "hash": "sha256-pWPMqqYVwfHb30tFrR2ic55A/ZSQvFkGr9WrXa41+TI="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/kauth-6.18.0.tar.xz",
+    "hash": "sha256-jG/uaUguej389+rMqctqGR7F0bCeClOeH31ddtCEA+k="
   },
   "kbookmarks": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/kbookmarks-6.17.0.tar.xz",
-    "hash": "sha256-BBuWZ9PUhRsOb6Yqn8ESqZOKSHtMpSDu3eG1NWNiF/I="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/kbookmarks-6.18.0.tar.xz",
+    "hash": "sha256-QahF/9nv+42ULQTXb8OliwvyPT/TauuiHImrnrD8T4U="
   },
   "kcalendarcore": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/kcalendarcore-6.17.0.tar.xz",
-    "hash": "sha256-SgZ1xiEcrxg6BnGUskCT3GMBWhpZvge4ZM9F96zRjhM="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/kcalendarcore-6.18.0.tar.xz",
+    "hash": "sha256-TSMwrzXVbFnuafCPOEW6vumJbQABK8z7sUO9xXG8WOc="
   },
   "kcmutils": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/kcmutils-6.17.0.tar.xz",
-    "hash": "sha256-j2XvD09PMlrW4qMMsUJCIg+BGrHgMUFv0/qlRKxoPoo="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/kcmutils-6.18.0.tar.xz",
+    "hash": "sha256-YRTB7I63NzRhmpnklW3ORJgorzNsLNkdGb/rA+IhUo8="
   },
   "kcodecs": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/kcodecs-6.17.0.tar.xz",
-    "hash": "sha256-B7HG9sMJFWKamTRvn9WoVK/jZykZEfthAAkyd39+mPI="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/kcodecs-6.18.0.tar.xz",
+    "hash": "sha256-JH7amt5QJpkGLHuqynu5NpGjCPICwWWVRlKHXr53dCY="
   },
   "kcolorscheme": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/kcolorscheme-6.17.0.tar.xz",
-    "hash": "sha256-yL1F6ySPw42Bbk6w/ZSdkJwJo6WpCEjvbUBAw1lz97Q="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/kcolorscheme-6.18.0.tar.xz",
+    "hash": "sha256-FOmedMxjZkCsjXBfKHjXLQN5//Zx51wPE4MCSJiY1lE="
   },
   "kcompletion": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/kcompletion-6.17.0.tar.xz",
-    "hash": "sha256-8i5Mb6zsgSveSrjVagWziiQ92TYsjetPE2fvsbbmRmM="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/kcompletion-6.18.0.tar.xz",
+    "hash": "sha256-bQaIH/Ls5MKd9cPL43AMteNCUGRoamZ+hPBvKlcyocU="
   },
   "kconfig": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/kconfig-6.17.0.tar.xz",
-    "hash": "sha256-BnQ1skyp989WqM5bEIQ4oVYHsm3FKQWuB9wYfH4pSd4="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/kconfig-6.18.0.tar.xz",
+    "hash": "sha256-UXy/Z0ffkonW/Ohgpz1J5ZNUaFM0rkaOzVPxBn2dYYs="
   },
   "kconfigwidgets": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/kconfigwidgets-6.17.0.tar.xz",
-    "hash": "sha256-C8U2bTjcvhKuoyqoTnfpwnjTxjru1vUJr1KEijCkHiE="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/kconfigwidgets-6.18.0.tar.xz",
+    "hash": "sha256-qlp75ieKGXM/d+akNfhMPnGSayjxrDdmMTd4iQ1kCBM="
   },
   "kcontacts": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/kcontacts-6.17.0.tar.xz",
-    "hash": "sha256-GY2yW9x+f+4Rdm7/7ROtRDj2ohG+ihahzR6BXj688ho="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/kcontacts-6.18.0.tar.xz",
+    "hash": "sha256-pTLEfDwsgYKyrp54P/UhMRiWJRwqHdvjZLNJH5TBALY="
   },
   "kcoreaddons": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/kcoreaddons-6.17.0.tar.xz",
-    "hash": "sha256-AwPW0ennbPnsBqQazRpSCIpA3zooBel+HDJ7r2B4Qqo="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/kcoreaddons-6.18.0.tar.xz",
+    "hash": "sha256-4dA8/H1FmH7DHzEQT0cygSmA4AOL6rIiYz2hEI629C8="
   },
   "kcrash": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/kcrash-6.17.0.tar.xz",
-    "hash": "sha256-UvS93GQuaOlvjxizS7qAO4+fk8uM9eHRqrzP08UoXhM="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/kcrash-6.18.0.tar.xz",
+    "hash": "sha256-pmKTghsVH1dfz7WYSFeHSeJIxbqi8mKshnJdD2SzJOA="
   },
   "kdav": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/kdav-6.17.0.tar.xz",
-    "hash": "sha256-jYo7A8XFP1iiZgtYm4lzHRgro7xiLHbge/5sv1Cmk8c="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/kdav-6.18.0.tar.xz",
+    "hash": "sha256-w/BI18qfCUZHu2h/HqIYugC/OrOwej0au8KdrWd8VSY="
   },
   "kdbusaddons": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/kdbusaddons-6.17.0.tar.xz",
-    "hash": "sha256-V9ZAv6EcFmC13NPBxx1gWkBULRZX4E2b+Ge3Yb/ncvQ="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/kdbusaddons-6.18.0.tar.xz",
+    "hash": "sha256-3Olc0Ubhi0AMTfMeqMm7uo+RnjKaUtwaGWNRhKyF5Jo="
   },
   "kdeclarative": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/kdeclarative-6.17.0.tar.xz",
-    "hash": "sha256-tTY9/HNU0foe1J1xdaAzSo72boK7OJukuv/m93jy4ro="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/kdeclarative-6.18.0.tar.xz",
+    "hash": "sha256-3EKnTGQoHmeY0HzZ7VMm9vPYIkfy4p58qYVaNss6Hmw="
   },
   "kded": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/kded-6.17.0.tar.xz",
-    "hash": "sha256-T18EudvPOgukKBVBnZabAaZiQCTRSZTVQKlzpjcc8nc="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/kded-6.18.0.tar.xz",
+    "hash": "sha256-yQ4+5r+ZHzIKxCiywSavv+ETCnTu5nJAWBBYgwcuWII="
   },
   "kdesu": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/kdesu-6.17.0.tar.xz",
-    "hash": "sha256-ZmiZrVRre9AC4/wWlwMviSDOcmHfLvUZ6B1KrpGXESM="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/kdesu-6.18.0.tar.xz",
+    "hash": "sha256-MgOwRxE88IvKOYHt5lfkW0F6fNDyh5u0+ekBrU5ZRhY="
   },
   "kdnssd": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/kdnssd-6.17.0.tar.xz",
-    "hash": "sha256-bhaBoBpM0JZQuk3hu61OwD0/ZFL8B/9PdOJLJAQPPgo="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/kdnssd-6.18.0.tar.xz",
+    "hash": "sha256-xI8ogdlmTA7hK3CRxWy7HpWafpYM8tUsbIfm/KrxPH8="
   },
   "kdoctools": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/kdoctools-6.17.0.tar.xz",
-    "hash": "sha256-J7DssCMieDcQPj+mrePeCqTV9W9PbJeplv5u50vonS8="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/kdoctools-6.18.0.tar.xz",
+    "hash": "sha256-5z3bLfsbBh4C03hh71jC1Y2vGBfhzlQ3N/96vyhLyYQ="
   },
   "kfilemetadata": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/kfilemetadata-6.17.0.tar.xz",
-    "hash": "sha256-K7mpmEarD3NjbsNPuiRJCKEjWR9/dFi6uRuM+yOSMEQ="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/kfilemetadata-6.18.0.tar.xz",
+    "hash": "sha256-BcSwlViFtG/tbcI5mHYP2uWVmalgFZ7ET3eddJigiDQ="
   },
   "kglobalaccel": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/kglobalaccel-6.17.0.tar.xz",
-    "hash": "sha256-/D1AVVQmORRbPkUGgmR0XGEfw+zw0BROqjUyA4+pcfE="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/kglobalaccel-6.18.0.tar.xz",
+    "hash": "sha256-y5p7DukzZWIHlY+ylb8U+/vIKNXZaPYB/SitaHf9tDg="
   },
   "kguiaddons": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/kguiaddons-6.17.0.tar.xz",
-    "hash": "sha256-XQfbyOJKsQd951t4MKHzYt/zcQ+wQdYbjaAsV3BWq2s="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/kguiaddons-6.18.0.tar.xz",
+    "hash": "sha256-LiuHKALRsnsYVRL/qYlZBueqNDjL8TeEbM/4IWu+xGY="
   },
   "kholidays": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/kholidays-6.17.0.tar.xz",
-    "hash": "sha256-W459+Ie/eQ7d1lM5EO76mwCnfyZ1Jg2nHza5XLdk+rI="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/kholidays-6.18.0.tar.xz",
+    "hash": "sha256-SdyJLZjuSTppbdcw9aDhYktGyn10aih38FcAer6fIVE="
   },
   "ki18n": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/ki18n-6.17.0.tar.xz",
-    "hash": "sha256-UPhn2UjBWq2Rw8V/4vZGLNvziB+rb9mbhbFWFvBzmD4="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/ki18n-6.18.0.tar.xz",
+    "hash": "sha256-0Mv780J8A2jaoj+faLPLWwOtN7aCBZFJGz6ooKKL6mE="
   },
   "kiconthemes": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/kiconthemes-6.17.0.tar.xz",
-    "hash": "sha256-XPCyBijTAER3cMSrAO2yJezIVWF5KSPsAIP5vJ4LQkc="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/kiconthemes-6.18.0.tar.xz",
+    "hash": "sha256-uXFGCUn6/Jjnrik/NWNcL9YQGm/Eay9PzmS7IUQOzgQ="
   },
   "kidletime": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/kidletime-6.17.0.tar.xz",
-    "hash": "sha256-H2fSZ0nenwn0qw3Esj5T7LhNkhsdUtYSgi/cU8NMOzc="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/kidletime-6.18.0.tar.xz",
+    "hash": "sha256-RK/IhUOyPFGetfVefFEgzNbU6y6qpb7iTj+15KaV2rc="
   },
   "kimageformats": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/kimageformats-6.17.0.tar.xz",
-    "hash": "sha256-GAtnD3ZrrnQDQOWv0gROoIJC6pNUWbuVvIAxPQYgZqg="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/kimageformats-6.18.0.tar.xz",
+    "hash": "sha256-nTc+9TYqqNcVQc7CiVQVyVypFGJtyw3WsM7vSR3LrkY="
   },
   "kio": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/kio-6.17.0.tar.xz",
-    "hash": "sha256-0A1JUhmPjp/0QzWzQHFGFeASSFftvWfElktQ4MkT1i0="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/kio-6.18.0.tar.xz",
+    "hash": "sha256-qXrOwUB+HwDKdOY5ZOdgiCjUQxv+CuvpAQwpa7Y4e9o="
   },
   "kirigami": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/kirigami-6.17.0.tar.xz",
-    "hash": "sha256-C3+3GaIx/+t/zETIupA+rRO0NYxBnV8LFVUtP8hO11s="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/kirigami-6.18.0.tar.xz",
+    "hash": "sha256-4FdL9fUwp82Y4DQkmGgfQ3S+/xCOdCYgY7EF4cl3+GY="
   },
   "kitemmodels": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/kitemmodels-6.17.0.tar.xz",
-    "hash": "sha256-uQBEF7XpuzMJQ0q5CBmIlZD2v6MtSmU4jQUt9DLAsWY="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/kitemmodels-6.18.0.tar.xz",
+    "hash": "sha256-iHZTsVca0K/UuDatJFGkKwdlfQ7t4aJijpxpECziPeE="
   },
   "kitemviews": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/kitemviews-6.17.0.tar.xz",
-    "hash": "sha256-MdHI/2Syju8hbmOkQ6zNxiHFP1HsI+ahN9nghil0L9E="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/kitemviews-6.18.0.tar.xz",
+    "hash": "sha256-90wD4uw2cjjsOVsfJDiHiZnCvj4ptBtr1KPM0ERA4po="
   },
   "kjobwidgets": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/kjobwidgets-6.17.0.tar.xz",
-    "hash": "sha256-DcVt4ZvON2m3jDTasTmViAFxgPKY3oQZ7aGQmkIRtiQ="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/kjobwidgets-6.18.0.tar.xz",
+    "hash": "sha256-5zn/JUxPo0wN4Aqi2d7uE4E12ZzQtG712yU8GMArzpg="
   },
   "knewstuff": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/knewstuff-6.17.0.tar.xz",
-    "hash": "sha256-EFnLfNubqBcN6CoIxoM0kAB6FSpG5L2+JDBO7dwmPWY="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/knewstuff-6.18.0.tar.xz",
+    "hash": "sha256-fnIXNav34vb4wPQjJPiFvK0RFMMXrHm/q8cF+4AY26U="
   },
   "knotifications": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/knotifications-6.17.0.tar.xz",
-    "hash": "sha256-t4AcVGk15ggqctTH3QOHQHtqGQWriN6b3a82mo7KQUE="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/knotifications-6.18.0.tar.xz",
+    "hash": "sha256-WTywDJ4EAYR3uhRgMfbUb0B5xjfGpGYwVmcS2EK586g="
   },
   "knotifyconfig": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/knotifyconfig-6.17.0.tar.xz",
-    "hash": "sha256-5aCPeHL/uDb7/pcm64bBBOMK/FWZYTjZZXMfV5SYEmM="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/knotifyconfig-6.18.0.tar.xz",
+    "hash": "sha256-moF/tOGDO+AUNwutxr2/Rk8aoE4FQBb8O8r9BToZrag="
   },
   "kpackage": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/kpackage-6.17.0.tar.xz",
-    "hash": "sha256-eNIxoiM5SSLQKVfheReiCN4OmCJPIfwQ5TislxvbQqQ="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/kpackage-6.18.0.tar.xz",
+    "hash": "sha256-G8LkO/IjncIOg2twh3Yx4QMFf7FKlGcpDHb6Rf8Chw4="
   },
   "kparts": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/kparts-6.17.0.tar.xz",
-    "hash": "sha256-HmTUJs5HUBqP8brIwjZvDNFT5s1NRA6CfrABXZ44w+k="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/kparts-6.18.0.tar.xz",
+    "hash": "sha256-hG5SLmr/KiGQZKUum67v37y+px2tsYELnFjLnEGCFgQ="
   },
   "kpeople": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/kpeople-6.17.0.tar.xz",
-    "hash": "sha256-3Q7EubrtQKL5YM5JA73HkHP1UZaTkzFOOql8dfcw978="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/kpeople-6.18.0.tar.xz",
+    "hash": "sha256-Cbop7+thLu9OVIFPH5Hi0HyJQubPLCMXbZ8wbWhUTSs="
   },
   "kplotting": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/kplotting-6.17.0.tar.xz",
-    "hash": "sha256-ZlSWW2PQhXwxwhgX5WkxaEwy3d8DXoMWnKbqfWuaJkM="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/kplotting-6.18.0.tar.xz",
+    "hash": "sha256-yf25n9HHX1iOLxXvhDM/6t8yeoeMJDJOREk9A+WT68k="
   },
   "kpty": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/kpty-6.17.0.tar.xz",
-    "hash": "sha256-lqcWh6jeC+zDSoFXVy0kQLqNS5dv1dCBMzHf2GuSqrs="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/kpty-6.18.0.tar.xz",
+    "hash": "sha256-P4AGOPzA2+oIEJMKHy3s+muJS7AHMv+GRhgsff0qx20="
   },
   "kquickcharts": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/kquickcharts-6.17.0.tar.xz",
-    "hash": "sha256-HiBqloTYgs4sFH5DY5LcPvbNp55Lwt31qgOY0uLdxaQ="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/kquickcharts-6.18.0.tar.xz",
+    "hash": "sha256-lB6tN40C4FgbcGY5x89HQzmBj2zUjZGGRngvcbx/dMs="
   },
   "krunner": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/krunner-6.17.0.tar.xz",
-    "hash": "sha256-nUpcDHSwz6njXDHediYz3ewEOcUPpEvIW+woraAQaRI="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/krunner-6.18.0.tar.xz",
+    "hash": "sha256-aaILTlVNh2PvSlKXjkYFa1mO+47FhKx75b8GyjGNtRw="
   },
   "kservice": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/kservice-6.17.0.tar.xz",
-    "hash": "sha256-sBRpfqO6NZ9GpunPlQ17vXqc8J6Vs2cYw2tmBalCSu4="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/kservice-6.18.0.tar.xz",
+    "hash": "sha256-0IrKdNzFTaKd0re8QE7Z5uxoisx3g5tLj7w3K16jULg="
   },
   "kstatusnotifieritem": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/kstatusnotifieritem-6.17.0.tar.xz",
-    "hash": "sha256-Z4qb/IcAZtVBO7z6CaVrgrCv/SvCIs5XAdAqixKe3ZE="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/kstatusnotifieritem-6.18.0.tar.xz",
+    "hash": "sha256-14qiDhhY9wBHjuzttJcUFg1eBLSg0Xe8pDVaoaD31zA="
   },
   "ksvg": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/ksvg-6.17.0.tar.xz",
-    "hash": "sha256-Nyjalmky8g8ZClRaf0Lt6i+b2+bXJ6W8G1V+9RVbf5Q="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/ksvg-6.18.0.tar.xz",
+    "hash": "sha256-DqsrpTKQa2Eq/uL7+oAqiNf0Vw1MMilyy23r0yAHXBA="
   },
   "ktexteditor": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/ktexteditor-6.17.0.tar.xz",
-    "hash": "sha256-mQTAxckzo2jW9JLZ4RbMziAQVNWgKbiw/gdZ/4frjKM="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/ktexteditor-6.18.0.tar.xz",
+    "hash": "sha256-T4q7BDagxspQH3vjkZdXVssH+OQD06/n7C8C0Sv3tRY="
   },
   "ktexttemplate": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/ktexttemplate-6.17.0.tar.xz",
-    "hash": "sha256-FddZQdFerDzRJDBmsTow1sFFHKYwsMKbNiS+NK1z6XI="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/ktexttemplate-6.18.0.tar.xz",
+    "hash": "sha256-y7ZQXDWo7cDm/vt9JP3oJ17v3Jc1QHKXrOAqfEDzfgY="
   },
   "ktextwidgets": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/ktextwidgets-6.17.0.tar.xz",
-    "hash": "sha256-M9RuzdA/9oWC2lzvJRkhqMbnpdt62b/QQyywBxKsKeM="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/ktextwidgets-6.18.0.tar.xz",
+    "hash": "sha256-mvsTaAbouVw0IR4drmbkzxTXqsKrJE1SZMqsToI9jt8="
   },
   "kunitconversion": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/kunitconversion-6.17.0.tar.xz",
-    "hash": "sha256-8mJaS6JbMyn7lzAkkHO800m3o0Y2IUjH+peYnvx+XMo="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/kunitconversion-6.18.0.tar.xz",
+    "hash": "sha256-I6Sl2ZRmb52ypaPCUQOPLvHZeEEZUJJXAvt5BgztMcg="
   },
   "kuserfeedback": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/kuserfeedback-6.17.0.tar.xz",
-    "hash": "sha256-DxtTYf+m//Euw9/Xo+SxsqpuutxK/MA6nTHC1JvsfK8="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/kuserfeedback-6.18.0.tar.xz",
+    "hash": "sha256-tiOrUaW2krGzhdlAy0wArgENzdjCotbiMVn/gVuPHlI="
   },
   "kwallet": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/kwallet-6.17.0.tar.xz",
-    "hash": "sha256-RMr2kfR7okby77E/nI9xI8fmdF1CgVYCKLgVjMi5PX0="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/kwallet-6.18.0.tar.xz",
+    "hash": "sha256-yGMOGygLmu5E8zZzAvzjgTcKYRVX8ZQZCLkobjiR0WM="
   },
   "kwidgetsaddons": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/kwidgetsaddons-6.17.0.tar.xz",
-    "hash": "sha256-3LMzh5U80EKdQpfWKLSHLno6lwzOXqhLRGZ32LdIfqE="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/kwidgetsaddons-6.18.0.tar.xz",
+    "hash": "sha256-DC+wB0T/2ey3Ux7lp5wdtLQGdT8lBWUSLzrdk88gCvs="
   },
   "kwindowsystem": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/kwindowsystem-6.17.0.tar.xz",
-    "hash": "sha256-JZq+9YsJrRqAIrXLlIMamPPltcx8ZfegtAvmQ2F1b2M="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/kwindowsystem-6.18.0.tar.xz",
+    "hash": "sha256-oKBGA5oRuuus2W2DbldluYFCb2DSzqn/mpm6jb5WF44="
   },
   "kxmlgui": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/kxmlgui-6.17.0.tar.xz",
-    "hash": "sha256-oYBxacosOGqNPiXLKwZlVOSWY6bj9jLxoZaO9UdkMOM="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/kxmlgui-6.18.0.tar.xz",
+    "hash": "sha256-bV4kDINWaEGawDZmb6TJnjR5eVxpiBAHY/gQyog1xAE="
   },
   "modemmanager-qt": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/modemmanager-qt-6.17.0.tar.xz",
-    "hash": "sha256-tB/h3ZoOFGrbTYCY1WnWsRKR9AyQ33DfuqatFlThjXY="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/modemmanager-qt-6.18.0.tar.xz",
+    "hash": "sha256-yMDBxtbIFe+hG44xu7P16AFHidfgur+hV0KAvmeR0BM="
   },
   "networkmanager-qt": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/networkmanager-qt-6.17.0.tar.xz",
-    "hash": "sha256-2Dvq6Gf7fWaYhvUTiT+O7Fi116JLQp2J3FxsCLej9OA="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/networkmanager-qt-6.18.0.tar.xz",
+    "hash": "sha256-SSg2p0oDukP6z1LoJ0KPiI8T1uK7g3SBmGlwcoCgMQw="
   },
   "prison": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/prison-6.17.0.tar.xz",
-    "hash": "sha256-VULdBzPga+rm+M+L8n/5gfNCBf6YEl2RC+LFP/9HAHw="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/prison-6.18.0.tar.xz",
+    "hash": "sha256-OKTxVLObTS5LhtFvhIRgOdJ71wyybs1Ii1kfYS3UFB4="
   },
   "purpose": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/purpose-6.17.0.tar.xz",
-    "hash": "sha256-aJVl1esJmeHM2S6PhB/IJBqwJInKbDOfSNVBtbqTdko="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/purpose-6.18.0.tar.xz",
+    "hash": "sha256-pCjk9JVlgkCJngLxW3qSMOPDMGlyO0Phc0wh+hojuCU="
   },
   "qqc2-desktop-style": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/qqc2-desktop-style-6.17.0.tar.xz",
-    "hash": "sha256-YxvYnVyCp/k+omvCB50d+Bwy518XfTNGqcsQqc10d5c="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/qqc2-desktop-style-6.18.0.tar.xz",
+    "hash": "sha256-kaYOD++ilKM38lGcd/8kBbhu/5nz6g6Pw+NCZe9GcPI="
   },
   "solid": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/solid-6.17.0.tar.xz",
-    "hash": "sha256-F/BRDvE0tm5kfuIXtkhwUy11fHIcgV8gxJVnuXnJxyU="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/solid-6.18.0.tar.xz",
+    "hash": "sha256-d2jB2n7jSp43z7a1tyfmkMgBNMpCS1Ji5APkjM+BLd8="
   },
   "sonnet": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/sonnet-6.17.0.tar.xz",
-    "hash": "sha256-Sv726cpy7bbCKAC0rPtFDfcSHlB3yFITrKX1arn0Fgs="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/sonnet-6.18.0.tar.xz",
+    "hash": "sha256-LZTJV6PF8iMmU614KykeK5We6m3Kg8wJyuYhvJg0qyU="
   },
   "syndication": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/syndication-6.17.0.tar.xz",
-    "hash": "sha256-1acUsJ72pQtn9V1Y+Mbu+hu6VSUn3tEUWEi1RmMw6pM="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/syndication-6.18.0.tar.xz",
+    "hash": "sha256-oC92+KlCKF+KZCM/sJ9k0o9R7vnpb0td19E9TIOTO5Q="
   },
   "syntax-highlighting": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/syntax-highlighting-6.17.0.tar.xz",
-    "hash": "sha256-PRa+wPvrhTvmhMNfR1UNWYFNsfS3B+x3uGLzZQ81P8w="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/syntax-highlighting-6.18.0.tar.xz",
+    "hash": "sha256-i+gFciGpgsjR/kL5VFT6yWEOtRl1ImxmUmiSk80zW/0="
   },
   "threadweaver": {
-    "version": "6.17.0",
-    "url": "mirror://kde/stable/frameworks/6.17/threadweaver-6.17.0.tar.xz",
-    "hash": "sha256-dx/4nBwBKj6iuu1YyAPs1+iwuJKOOuvBHAffXM8FT0Q="
+    "version": "6.18.0",
+    "url": "mirror://kde/stable/frameworks/6.18/threadweaver-6.18.0.tar.xz",
+    "hash": "sha256-puf0yQubkwTvZ6D/+t13ZVdXxl977gDDWziu/IaeMng="
   }
 }
\ No newline at end of file
