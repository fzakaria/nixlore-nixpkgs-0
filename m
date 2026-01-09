From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nix on aarch64-darwin (all nix versions probably)
Date: Fri, 09 Jan 2026 11:31:12 +0000
Message-ID: <476794.c3728531544@nixpkgs.nixlore.dev>
In-Reply-To: <476794@nixpkgs.nixlore.dev>
References: <476794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476794#issuecomment-3728531544
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like lix is also failing in a similar fashion. [@NixOS/lix-maintainers](https://github.com/orgs/NixOS/teams/lix-maintainers).

We figured out the various root causes: https://gerrit.lix.systems/c/lix/+/4891
([#Infra > &#96;macos-builder02&#96; DISABLED](https://zulip.lix.systems/#narrow/channel/7-Infra/topic/.60macos-builder02.60.20DISABLED/with/4440))

Thanks for the ping.
