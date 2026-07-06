From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.tsc: 0.18.0 -> 0.19.4
Date: Mon, 06 Jul 2026 12:51:14 +0000
Message-ID: <473421.c4892987865@nixpkgs.nixlore.dev>
In-Reply-To: <473421@nixpkgs.nixlore.dev>
References: <473421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473421#issuecomment-4892987865
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, just found this in the [doc][1] of reviewing package updates:

> Reviewing process:
> - Ensure that the meta field information fits the guidelines and is correct:
>   - If the package has no maintainer, a maintainer must be set.
>   This can be the update submitter or a community member that accepts to take maintainership of the package.

Maybe the doc should be changed?  It does not align with how I think `r-ryantm` PRs are reviewed and merged.

[1]: https://github.com/NixOS/nixpkgs/blob/266a3597f538657576ca4b476bb032b68bace284/pkgs/README.md?plain=1#L1083-L1086
