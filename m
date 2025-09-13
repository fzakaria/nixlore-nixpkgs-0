From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toml11_4: init
Date: Sat, 13 Sep 2025 17:15:14 +0000
Message-ID: <442668.c3288649969@nixpkgs.nixlore.dev>
In-Reply-To: <442668@nixpkgs.nixlore.dev>
References: <442668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442668#issuecomment-3288649969
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is indeed something that Lix could depend upon. However at the time of making [the comment](https://github.com/NixOS/nixpkgs/pull/430607#issuecomment-3216806412) I underestimated the urgency of the toml11 bump, while overestimating the difficulty of preparing fixed Lix versions. If the nix team agrees it would probably be better to go ahead with https://github.com/NixOS/nixpkgs/pull/430607 and update Nix and Lix to fixed versions.
