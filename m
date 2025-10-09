From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildstream: 2.5.0 -> 2.6.0
Date: Thu, 09 Oct 2025 14:13:08 +0000
Message-ID: <450036.c3386071517@nixpkgs.nixlore.dev>
In-Reply-To: <450036@nixpkgs.nixlore.dev>
References: <450036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450036#issuecomment-3386071517
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this isn't Buildstream. Your action has got a hash mis-match, but I checked with the maintainers, and we haven't made any changes to the `2.6.0` tag - so I think this is a transient error. And there's no build errors in CI on Nixpkgs here either.
