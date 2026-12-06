From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg_25_experimental: init at 2.5.24
Date: Sun, 06 Dec 2026 11:03:55 +0000
Message-ID: <515601.c7456317934@nixpkgs.nixlore.dev>
In-Reply-To: <515601@nixpkgs.nixlore.dev>
References: <515601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515601#issuecomment-7456317934
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dstremur,

> Here's what I propose:
> 
>     1. Rename the package from `gnupg_25_experimental` to `gnupg_25`.
> 
>     2. Keep the existing `gnupg` 2.4.x package as the default.
> 
>     3. Update the package description to remove the experimental classification
>         and add a note in the long description explaining the potential OpenPGP
>         interoperability issues, particularly regarding post-quantum cryptography formats.

yes, I think that is a perfectly good solution and I would be completely happy to go this route.
