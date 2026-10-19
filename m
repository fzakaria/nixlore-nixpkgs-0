From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages: add license information
Date: Mon, 19 Oct 2026 11:57:02 +0000
Message-ID: <540767.r5571160458@nixpkgs.nixlore.dev>
In-Reply-To: <540767@nixpkgs.nixlore.dev>
References: <540767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540767#pullrequestreview-5571160458
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

OK, I checked again and it's [functionally identical](https://github.com/NixOS/nixpkgs/compare/4bd33845770de2d06d0a583412c066e152f5d16e..632ed99fc1d66f2a72e1513d84f4f71ffaedf3f4?diff=split&w) to the already approved version, so good to go. (Rblpapi is not listed explicitly, but it is unfree (as it should be), because of `"spdx": null` in the JSON file.)

Reviewed-by: Kupac <Kupac@users.noreply.github.com>
