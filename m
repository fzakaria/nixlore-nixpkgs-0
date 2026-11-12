From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wgnord: 0.2.2 -> 0.2.2-unstable-2026-11-01
Date: Thu, 12 Nov 2026 14:35:17 +0000
Message-ID: <584378.c6826530060@nixpkgs.nixlore.dev>
In-Reply-To: <584378@nixpkgs.nixlore.dev>
References: <584378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584378#issuecomment-6826530060
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > @novalkun is there anything else I can do for you to get it merged?
> > 
> > 
> > nothing on me. we must wait for a committer to review/merge this. i cannot merge PR on nixos
> 
> You actually can as a package maintainer, as explained in [the docs](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#nixpkgs-merge-bot) leaving a comment with `@NixOS/nixpkgs-merge-bot merge` will trigger a merge.

Right, but the merge bot also needs the PR to be approved or opened by a committer (https://github.com/NixOS/nixpkgs/blob/master/ci/README.md#merge-bot-constraints), and neither of us is one. Once a committer approves, I'll trigger the merge bot (or often he/she would merge it).

i can use bot merge on backport release 26.05 later, i have done it several times, as long as the backport is opened by r-ryantm
