From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Drop `resholve` to unblock Python 2.7 removal
Date: Sun, 03 May 2026 02:44:48 +0000
Message-ID: <515180.c4365240118@nixpkgs.nixlore.dev>
In-Reply-To: <515180@nixpkgs.nixlore.dev>
References: <515180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515180#issuecomment-4365240118
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This can also be achieved by the PR author of the version update running resholve manually, which would allow all of the Python 2 stuff to be moved to the resolve repo.
> Running resholve can probably even be automated in the update script.

This assumes that everyone will run resholve manually or use the update script. I doubt that this assumption is sound.
