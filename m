From: "galderz" <galderz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] incus-spawn: 0.2.15 -> 0.3.12
Date: Tue, 03 Nov 2026 07:54:04 +0000
Message-ID: <574091.c6598333492@nixpkgs.nixlore.dev>
In-Reply-To: <574091@nixpkgs.nixlore.dev>
References: <574091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574091#issuecomment-6598333492
X-GitHub-Login: galderz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yzhou216 I can't see what the error was here.

I do see errors in https://nixpkgs-update-logs.nixos.org/incus-spawn/2026-10-26.log:

```
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/4b5lyripqmwfbha9c9p3jy1z6iznkagv-incus-spawn-0.4.2/share/bash-completion/completions/isx.bash' does not exist or has zero size
```

I'm looking into ^
