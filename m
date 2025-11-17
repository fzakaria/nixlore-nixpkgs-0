From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] build-support/php: improve PHP builder stability
Date: Mon, 17 Nov 2025 12:32:16 +0000
Message-ID: <459254.c3541612896@nixpkgs.nixlore.dev>
In-Reply-To: <459254@nixpkgs.nixlore.dev>
References: <459254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459254#issuecomment-3541612896
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks promising. I'll try to build it locally later today. @drupol could you resolve the conflict?

It would be nice to participate to [the Discourse thread](https://discourse.nixos.org/t/reinforcements-for-php-maintenance-needed/71794/14) about this because in case we decide to use one solution or another, I will have to recalculate the hashes in all the files... and it's extremely boring and time consuming. Before doing it, I would like to reach a consensus with all the people involved.

@onny I would still like to understand why you added `composerNoDev = false`.
