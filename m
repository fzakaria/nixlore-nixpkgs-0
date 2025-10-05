From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dafny: 4.10.0 -> 4.11.0
Date: Sun, 05 Oct 2025 05:26:56 +0000
Message-ID: <448610.c3368765985@nixpkgs.nixlore.dev>
In-Reply-To: <448610@nixpkgs.nixlore.dev>
References: <448610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448610#issuecomment-3368765985
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ah, error: derivation '/nix/store/6n9qy80gsg516clfp51g07zbw2y3iq0s-Dafny-4.11.0.drv' specifies a sandbox profile, but this is only allowed when 'sandbox' is 'relaxed'

Seems to be a dotnet thing, not specifically related to this package.
