From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 257.7 -> 257.8
Date: Thu, 07 Aug 2025 18:24:45 +0000
Message-ID: <431789.c3165294681@nixpkgs.nixlore.dev>
In-Reply-To: <431789@nixpkgs.nixlore.dev>
References: <431789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431789#issuecomment-3165294681
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> yes, in this case the merge-base does not include the preceeding 257.7 bump, but you can cherry-pick that onto your merge base and git won't merge the identical patch again later if you open the PR with the merge base + 256.7 update

oh, I thought GitHub will displays the 257.7 update, I'll rebase right away.
