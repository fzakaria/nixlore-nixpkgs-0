From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen: fix finalSection detection when using a debug build
Date: Sun, 26 Jul 2026 16:24:05 +0000
Message-ID: <484410.r4782136446@nixpkgs.nixlore.dev>
In-Reply-To: <484410@nixpkgs.nixlore.dev>
References: <484410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484410#pullrequestreview-4782136446
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am so sorry for not reviewing this PR; as the review-request bot is not aware of this file, I was completely unaware that this was submitted.

The change looks good, and so long as it doesn't break non-debug builds I'm inclined to accept it. Could you rename the commit to use the `nixos/xen:` prefix instead, as this affects a module?

Again, I sincerely apologise for the unreasonable delay.
