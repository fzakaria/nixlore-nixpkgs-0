From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: replace container activation scripts
Date: Tue, 24 Mar 2026 15:37:17 +0000
Message-ID: <499313.c4119266130@nixpkgs.nixlore.dev>
In-Reply-To: <499313@nixpkgs.nixlore.dev>
References: <499313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499313#issuecomment-4119266130
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> well, we could probably just extend the incus tests to do a nixos-rebuild, which should exercise the code path since the incus tests build the images.

I added this to the existing test.
