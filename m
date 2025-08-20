From: "andrewg-xyz" <andrewg-xyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grype: 0.92.2 -> 0.98.0
Date: Wed, 20 Aug 2025 14:09:23 +0000
Message-ID: <434824.c3206582352@nixpkgs.nixlore.dev>
In-Reply-To: <434824@nixpkgs.nixlore.dev>
References: <434824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434824#issuecomment-3206582352
X-GitHub-Login: andrewg-xyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > * Introduce [update scripts](https://wiki.nixos.org/wiki/Nixpkgs/Update_Scripts?utm_source=chatgpt.com) `passthru.updateScript` to alleviate updates in the future.
> 
> Was this intended to be added? There isn't a change related to this in this PR.

Originally I had included the `updateScript` but removed after a comment. Thank you for catching, I've removed from the PR description.
