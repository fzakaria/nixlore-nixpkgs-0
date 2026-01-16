From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve systemd creds support for radicle
Date: Fri, 16 Jan 2026 19:31:18 +0000
Message-ID: <475836.r3672310790@nixpkgs.nixlore.dev>
In-Reply-To: <475836@nixpkgs.nixlore.dev>
References: <475836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475836#pullrequestreview-3672310790
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eliasvasylenko thank you for working on this. I have not tested the code yet but did try to understand the code. I left a few suggestions, mostly nitpicks or questions.
Though it introduces a significant amount of code I hope you'll be able to convince @arianvp from the systemd team to approve a revision on this PR as I think the mechanism it introduces is much overdue to ease the support of encrypted credentials.
Thanks again for your work here.
