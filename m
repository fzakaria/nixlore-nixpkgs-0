From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] usbsdmux: 24.1.1 -> 25.8
Date: Wed, 03 Sep 2025 05:42:54 +0000
Message-ID: <438658.r3179021169@nixpkgs.nixlore.dev>
In-Reply-To: <438658@nixpkgs.nixlore.dev>
References: <438658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438658#pullrequestreview-3179021169
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] builds on NixOS unstable
```
$ ./bin/usbsdmux /dev/sg0 get
dut
```
- [x] binaries work in so far that a usbsdmux is detected correctly

Reviewed-by: Emantor <Emantor@users.noreply.github.com>
