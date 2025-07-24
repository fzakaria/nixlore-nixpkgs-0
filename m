From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Thu, 24 Jul 2025 09:42:26 +0000
Message-ID: <426401.c3112783349@nixpkgs.nixlore.dev>
In-Reply-To: <426401@nixpkgs.nixlore.dev>
References: <426401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426401#issuecomment-3112783349
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm still having issues with building even after reverting [5240499](https://github.com/NixOS/nixpkgs/commit/5240499fb672c5f7e25cd84bff780062cb3cf75a) and cherry-picking [#427905](https://github.com/NixOS/nixpkgs/pull/427905)
> 
> Getting some weird compiler segfault

I am currently building the same to see if I can repro your segfault.
