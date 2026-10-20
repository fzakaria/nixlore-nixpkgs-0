From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixVersions.nix_2_31: drop
Date: Tue, 20 Oct 2026 21:07:06 +0000
Message-ID: <576127.c6301499654@nixpkgs.nixlore.dev>
In-Reply-To: <576127@nixpkgs.nixlore.dev>
References: <576127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576127#issuecomment-6301499654
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stepbrobd thanks, squashed in and added co-authored-by. I missed quite a few things. Not sure about nix-plugins in the long run, it hasn't been maintained at all and I don't think the current state of the packaging that it has can even work (especially how it'd need to be part of the nixComponents scope to be version-dependent). But let's roll with it for now I guess
