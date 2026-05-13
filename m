From: "stiermid" <stiermid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nnote: init at 0.1.3
Date: Wed, 13 May 2026 08:21:19 +0000
Message-ID: <512095.c4438874023@nixpkgs.nixlore.dev>
In-Reply-To: <512095@nixpkgs.nixlore.dev>
References: <512095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512095#issuecomment-4438874023
X-GitHub-Login: stiermid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback and for reviewing the package!

That makes sense — I understand the concern regarding the maturity and long-term relevance requirements for inclusion in nixpkgs.

I think using NUR for now is probably the better approach until the project becomes more established and gains more users. I’ll also look into adding a `flake.nix` file to the upstream repository so the package can still be used easily through flakes.

Thanks again for the suggestions and the review!
