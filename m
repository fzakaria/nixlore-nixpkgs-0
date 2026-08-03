From: "srd424" <srd424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vivaldi: 26.05 8.1.4087.48 undefined symbol: av_dynamic_hdr_smpte2094_app5_to_t35
Date: Mon, 03 Aug 2026 19:43:24 +0000
Message-ID: <542284.c5170949972@nixpkgs.nixlore.dev>
In-Reply-To: <542284@nixpkgs.nixlore.dev>
References: <542284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542284#issuecomment-5170949972
X-GitHub-Login: srd424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it's worth reopening this as it's happening once more in the `nixos-unstable` (rev [0954f7e](https://github.com/NixOS/nixpkgs/commit/0954f7ee2f6bb3dc7d4e3d0d8bcb8fd4bde4cfc5)) branch (and with the many backports perhaps again in stable).

Yup, whatever broke this time seems to have been backported to 26.05/stable now too :(
