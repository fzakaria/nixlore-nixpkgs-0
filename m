From: "b1tflyyyy" <b1tflyyyy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zed-editor 1.0.0 update appears stuck in CI
Date: Tue, 12 May 2026 19:03:18 +0000
Message-ID: <519486.c4433805482@nixpkgs.nixlore.dev>
In-Reply-To: <519486@nixpkgs.nixlore.dev>
References: <519486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519486#issuecomment-4433805482
X-GitHub-Login: b1tflyyyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nixos-unstable` already ships `1.1.7`: https://nixpk.gs/pr-tracker.html?pr=514752 
> 
> Did you forget to update a channel or pinned nixpkgs input?

Yeah, I know, I meant nixos-stable  specifically this [CI](https://github.com/NixOS/nixpkgs/runs/73647964911).

The build finishes fine, but the job status still seems stuck. Though I might be missing something here.
