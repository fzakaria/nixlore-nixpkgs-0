From: "pmenke-de" <pmenke-de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soapysdrplay: 0.4.0 -> 0.5.2
Date: Sat, 20 Dec 2025 20:03:06 +0000
Message-ID: <472544.r3601245455@nixpkgs.nixlore.dev>
In-Reply-To: <472544@nixpkgs.nixlore.dev>
References: <472544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472544#pullrequestreview-3601245455
X-GitHub-Login: pmenke-de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me.

There is #446040 already though, which also updates to 0.5.2 whilst adding support for darwin (macOS).

I've now applied your fix regarding the minimum CMake version to that PR as well, so it should work (again), whichever PR gets merged (first)

Reviewed-by: pmenke-de <pmenke-de@users.noreply.github.com>
