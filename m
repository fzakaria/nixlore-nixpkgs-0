From: "trespaul" <trespaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: Rephrase doc-comment of 'legacyPackages'
Date: Sat, 21 Nov 2026 12:55:15 +0000
Message-ID: <565820.c7062904439@nixpkgs.nixlore.dev>
In-Reply-To: <565820@nixpkgs.nixlore.dev>
References: <565820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565820#issuecomment-7062904439
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@har7an Hey sorry for the delay, been swamped.

> [this commit](https://github.com/NixOS/nix/commit/3488fa7c6cef487d3f9501e89894f9e632e678db) doesn't follow your train of thought. Reading the commit (which introduced this behavior), the message seems to be: We want all of `nixpkgs` to become a "pure" flake some day, where all packages are exposed in `outputs.packages`. Lacking a short-term solution to achieve this, we resort to `legacyPackages` instead.

This makes sense; I was going off of what was there and what you initially changed. 

> I prefer the latest one

Agreed!
