From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] lib.systems: add ARM64EC MinGW and i686 LLVM MinGW
Date: Sun, 06 Dec 2026 07:22:22 +0000
Message-ID: <597544.r6209194050@nixpkgs.nixlore.dev>
In-Reply-To: <597544@nixpkgs.nixlore.dev>
References: <597544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597544#pullrequestreview-6209194050
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested `hello` & `stdenv.cc` on both platforms `mingw-ucrt-i686-llvm` & `mingw-ucrt-arm64ec`. 

Non-blocking: Add `fixes https://github.com/NixOS/nixpkgs/issues/585156`.

Reviewed-by: eveeifyeve <eveeifyeve@users.noreply.github.com>
