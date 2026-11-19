From: "ivyrs" <ivyrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grimmory: update frontend pnpmDeps to fetcherVersion 5
Date: Thu, 19 Nov 2026 20:25:41 +0000
Message-ID: <590066.c7021263718@nixpkgs.nixlore.dev>
In-Reply-To: <590066@nixpkgs.nixlore.dev>
References: <590066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590066#issuecomment-7021263718
X-GitHub-Login: ivyrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
1 package built:
grimmory

Logs can be found under:
[/home/ivy/.cache/nixpkgs-review/pr-590066-1/logs](file://alder/home/ivy/.cache/nixpkgs-review/pr-590066-1/logs)

$ /nix/store/yjayg12p5nvp8rfd76kinr2rrm248693-nix-output-monitor-2.2.0/bin/nom-shell --argstr local-system aarch64-linux --argstr nixpkgs-path /home/ivy/.cache/nixpkgs-review/pr-590066-1/nixpkgs --argstr nixpkgs-config-path /tmp/tmpvby6yuau.nix --argstr attrs-path /home/ivy/.cache/nixpkgs-review/pr-590066-1/attrs.nix --nix-path 'nixpkgs=/home/ivy/.cache/nixpkgs-review/pr-590066-1/nixpkgs nixpkgs-overlays=/tmp/tmp0u13pel6' /nix/store/d58qj6c98nj3swx2n4d6lq00s4fbmamv-nixpkgs-review-3.9.0/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix
this path will be fetched (1.6 MiB download, 9.1 MiB unpacked):
  /nix/store/x5b3k5pnynrjijw5bzvqrcbdhi5p81d3-bash-interactive-5.3p20
copying path '/nix/store/x5b3k5pnynrjijw5bzvqrcbdhi5p81d3-bash-interactive-5.3p20' from 'https://cache.nixos.org'
```

[pastebin with grimmory build logs](https://hst.sh/yubavipeto.txt)
