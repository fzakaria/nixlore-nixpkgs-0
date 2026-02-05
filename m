From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citron-emu: init at version 0.12.25
Date: Thu, 05 Feb 2026 19:21:00 +0000
Message-ID: <482846.r3758961622@nixpkgs.nixlore.dev>
In-Reply-To: <482846@nixpkgs.nixlore.dev>
References: <482846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482846#pullrequestreview-3758961622
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built and tested, LGTM. If not for the current state of the eden PR I would've merge this. However, in respect of https://github.com/NixOS/nixpkgs/pull/485097#pullrequestreview-3724927075 I'll go ahead and put this PR on your the radar as well @NixOS/nixpkgs-core.

I am in favor of distributing citron, please view my previous comment here as to why: https://github.com/NixOS/nixpkgs/pull/482846#issuecomment-3794794849

Both Citron and Eden have source code hosted on the clear net, however Citron in contrast to Eden displays a [firmer anti-piracy stance](https://citron-emu.org/docs/faq) while Eden only mentions "dumped/extracted from console" on their [quick start page](https://git.eden-emu.dev/eden-emu/eden/src/branch/master/docs/user/QuickStart.md) (their FAQ page is at the time of writing still pending). I have not viewed any of their Discord servers.

Reviewed-by: pbsds <pbsds@users.noreply.github.com>
