From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exiv2: fix i686-linux build
Date: Thu, 03 Sep 2026 08:58:05 +0000
Message-ID: <538986.c5523231173@nixpkgs.nixlore.dev>
In-Reply-To: <538986@nixpkgs.nixlore.dev>
References: <538986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538986#issuecomment-5523231173
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
/nix/store/wqxyw8alnig7vyfp6xvi4i49dhkrhwav-exiv2-0.28.9.drv

[...]
FAILED (failures=77, skipped=10)


40% tests passed, 3 tests failed out of 5

Total Test time (real) =   8.57 sec

The following tests FAILED:
          1 - bugfixTests (Failed)
          3 - tiffTests (Failed)
          5 - regressionTests (Failed)
Errors while running CTest
make: *** [Makefile:71: test] Error 8
```
