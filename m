From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rumdl: 0.0.169 -> 0.0.181
Date: Wed, 26 Nov 2025 11:58:50 +0000
Message-ID: <464300.c3580982591@nixpkgs.nixlore.dev>
In-Reply-To: <464300@nixpkgs.nixlore.dev>
References: <464300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464300#issuecomment-3580982591
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`aarch64-darwin` build on Hydra succeeded.

```console
> hydra-check rumdl --arch aarch64-darwin
Build Status for rumdl.aarch64-darwin on jobset nixpkgs/trunk
https://hydra.nixos.org/job/nixpkgs/trunk/rumdl.aarch64-darwin
✔                      rumdl-0.0.181  2025-11-25  https://hydra.nixos.org/build/315110601
✔                      rumdl-0.0.169  2025-11-24  https://hydra.nixos.org/build/314532567
```
