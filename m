From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_h2o:_2.3.0-rolling-2026-11-06_=E2=86=92_2.3.0-r?= =?utf-8?q?olling-2026-11-13?=
Date: Sun, 08 Nov 2026 12:23:16 +0000
Message-ID: <584930.c6721439139@nixpkgs.nixlore.dev>
In-Reply-To: <584930@nixpkgs.nixlore.dev>
References: <584930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584930#issuecomment-6721439139
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ nix-build -A h2o -A h2o.tests
/nix/store/i3j1lnykx00902c7f0j5fpjy8jrd0rqh-h2o-2.3.0-rolling-2026-11-08
/nix/store/4xcnmz3q1xc902ygbm8j4cxck5c9ca0d-vm-test-run-h2o-basic
/nix/store/y2ykbmkaaik0qxg7hss9civ4yafv922x-vm-test-run-h2o-mruby
/nix/store/2skbf77szy8pkxz61ixl7nsjsywr6fiv-vm-test-run-h2o-tls-recommendations
```
