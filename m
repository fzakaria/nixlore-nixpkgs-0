From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmic-comp: add xrdb to PATH
Date: Wed, 23 Sep 2026 20:23:38 +0000
Message-ID: <565236.c5802331853@nixpkgs.nixlore.dev>
In-Reply-To: <565236@nixpkgs.nixlore.dev>
References: <565236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565236#issuecomment-5802331853
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There already some policy on this for ``overrideAttrs`` (not ``override``):
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#overrideattrs-and-overridepythonattrs
