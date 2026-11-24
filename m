From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sogo: 5.12.13 -> 5.12.14
Date: Tue, 24 Nov 2026 15:40:40 +0000
Message-ID: <592566.c7136427599@nixpkgs.nixlore.dev>
In-Reply-To: <592566@nixpkgs.nixlore.dev>
References: <592566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592566#issuecomment-7136427599
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jceb If you attempt is to backport to 26.11, that isn't necessary yet. Branch off from master hasn't happened yet. Will though probably within the next few hours. But for now is merging to master sufficient to get it into 26.11.
That's also why there currently are only the staging and stagging-next backport labels.

More info about how our branches work can be found here: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#flow-of-merged-pull-requests

But we are admittedly currently in a rather weird transition period.
