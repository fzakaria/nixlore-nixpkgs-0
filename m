From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] alacritty{-graphics}: 0.15.1 -> 0.16.0
Date: Sat, 18 Oct 2025 11:24:49 +0000
Message-ID: <453142.r3353352653@nixpkgs.nixlore.dev>
In-Reply-To: <453142@nixpkgs.nixlore.dev>
References: <453142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453142#pullrequestreview-3353352653
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I suggest to convert this to a draft until the [graphics fork](https://github.com/ayosec/alacritty) has been updated.

If folks not using the graphics fork are keen on getting this in I suggest changing the version based on the `withGraphics` attribute to ensure that both variants continue to work properly.
