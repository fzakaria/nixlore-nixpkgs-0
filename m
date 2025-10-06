From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 0.14.0 -> 0.14.3
Date: Mon, 06 Oct 2025 10:36:47 +0000
Message-ID: <449071.c3370963964@nixpkgs.nixlore.dev>
In-Reply-To: <449071@nixpkgs.nixlore.dev>
References: <449071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449071#issuecomment-3370963964
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ## `nixpkgs-review` result
> > Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha?rgh-link-date=2025-10-06T10%3A32%3A20Z)
> > Command: `nixpkgs-review pr 449071` Commit: [`0dde2726488bbbab181882bd5802fdfbaf1b3a42`](https://github.com/NixOS/nixpkgs/commit/0dde2726488bbbab181882bd5802fdfbaf1b3a42) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0dde2726488bbbab181882bd5802fdfbaf1b3a42..pull/449071/head)) Merge: [`c8f1afbe66ad6508840acfd34fdd6adb2fbf8a9e`](https://github.com/NixOS/nixpkgs/commit/c8f1afbe66ad6508840acfd34fdd6adb2fbf8a9e)
> > Logs: [delafthi/nixpkgs-review-gha/actions/runs/18277519964](https://github.com/delafthi/nixpkgs-review-gha/actions/runs/18277519964)
> > ### `x86_64-linux`
> > ❌ 1 package failed to build:
> > ### `aarch64-linux`
> > ❌ 1 package failed to build:
> > ```
> > * opencode
> > ```
> > 
> > 
> >     
> >       
> >     
> > 
> >       
> >     
> > 
> >     
> >   
> > ### `x86_64-darwin` (sandbox = true)
> > ❌ 1 package failed to build:
> > ### `aarch64-darwin` (sandbox = true)
> > ❌ 1 package failed to build:
> 
> It seems the opencode updater didn't update the other hashes.

No, it doesn't. Sadly, we have to update them manually.
