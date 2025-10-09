From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caps2esc: fix build with CMake 4
Date: Thu, 09 Oct 2025 05:35:36 +0000
Message-ID: <449805.c3384201426@nixpkgs.nixlore.dev>
In-Reply-To: <449805@nixpkgs.nixlore.dev>
References: <449805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449805#issuecomment-3384201426
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your efforts, @leiserfg!

Please be aware of the recommendations offered in #445447 (especially point 3 at the top, further explained in @LordGrimmauld’s [comment](https://github.com/NixOS/nixpkgs/issues/445447#issuecomment-3379658679)).

Also, check #449861 as an example close to home, ~only missing the adition of `?full_index=1` to the URL. See my [comment](https://github.com/NixOS/nixpkgs/pull/449861/files#r2415650373)~.
