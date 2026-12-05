From: "sachin-sankar" <sachin-sankar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-about: 0.9.0 -> 0.9.1
Date: Sat, 05 Dec 2026 22:30:42 +0000
Message-ID: <538130.c7446791193@nixpkgs.nixlore.dev>
In-Reply-To: <538130@nixpkgs.nixlore.dev>
References: <538130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538130#issuecomment-7446791193
X-GitHub-Login: sachin-sankar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Looks like a config migration that downstream dependencies will have to adopt if they want to continue to build agents the current cargo-about release. Doesn't seem to be a nix issue with this crate.
> 
> That still means we have to fix these packages or wait for upstream to publish fixes before merging this update.

Upstream as been updated to `0.9.3` try to update the PR. @NickCao @ruffsl
