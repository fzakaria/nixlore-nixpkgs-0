From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] automake: 1.19 -> 1.20
Date: Mon, 16 Nov 2026 20:14:38 +0000
Message-ID: <584572.c6928000372@nixpkgs.nixlore.dev>
In-Reply-To: <584572@nixpkgs.nixlore.dev>
References: <584572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584572#issuecomment-6928000372
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we'd rather not; we prefer for our maintainership to be well-scoped to packages we care deeply about and understand well (tor things, rust toolchain, etc.), so that we can be truly confident in making and reviewing changes. put frankly, automake is Not That, and us looking at the last two updates has primary been motivated by the fact that *someone* needs to handle it, and in the absence of a listed maintainer, we have the capacity to do a decent bit of testing. we'd very much welcome you adding yourself as maintainer, though :). feel free to push a commit to this pr doing so, we can push that for you, or make a follow up. all's good with me.
