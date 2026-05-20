From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] sssd: 2.12.0 -> 2.13.0
Date: Wed, 20 May 2026 12:27:45 +0000
Message-ID: <522211.c4498378678@nixpkgs.nixlore.dev>
In-Reply-To: <522211@nixpkgs.nixlore.dev>
References: <522211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522211#issuecomment-4498378678
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @liberodark did you cherry-pick the original commit using the `-x` flag?

Hi,

To fix only the CVE, I took the liberty of making a dedicated PR so as not to repeat all the changes from 26.05 or master.
It is ok ?

Best Regards
