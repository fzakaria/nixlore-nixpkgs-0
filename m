From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_h2o:_2.3.0-rolling-2026-11-13_=E2=86=92_2.3.0-r?= =?utf-8?q?olling-2026-11-14?=
Date: Sat, 14 Nov 2026 02:15:30 +0000
Message-ID: <587935.c6870032934@nixpkgs.nixlore.dev>
In-Reply-To: <587935@nixpkgs.nixlore.dev>
References: <587935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587935#issuecomment-6870032934
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ nix-build -A h2o -A h2o.tests
/nix/store/af8gvx4bbgf2dnnxzvw0v83lpyamzgln-h2o-2.3.0-rolling-2026-11-14
/nix/store/i63gdfbl5hkqpmg92y1g3dzx6jpii81p-vm-test-run-h2o-basic
/nix/store/3jx55ynrsqkx3x7w5pv01qqfzdrrm1hw-vm-test-run-h2o-mruby
/nix/store/473cy06p8p37qy2w9hmr25a4la80bhc8-vm-test-run-h2o-tls-recommendations
```
