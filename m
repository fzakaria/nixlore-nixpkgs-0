From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] folo: 0.6.3 -> 1.10.0; add nix-update-script
Date: Tue, 30 Jun 2026 06:51:09 +0000
Message-ID: <442838.c4840672707@nixpkgs.nixlore.dev>
In-Reply-To: <442838@nixpkgs.nixlore.dev>
References: <442838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442838#issuecomment-4840672707
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we backport this? They increased the major version, but from 1.0.0's changelog I haven't seen breaking changes.

Yeah, we should backport this IMO. The version 0.6.3 is super outdated. The only breaking change I see is the change of tagging (now prefixed by desktop/mobile,...).
