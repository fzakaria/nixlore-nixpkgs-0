From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wash-cli: 0.39.0 -> 1.0.0-beta.10
Date: Sat, 01 Nov 2025 16:24:12 +0000
Message-ID: <457188.r3407588847@nixpkgs.nixlore.dev>
In-Reply-To: <457188@nixpkgs.nixlore.dev>
References: <457188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457188#pullrequestreview-3407588847
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```console
[nix-shell:~/.cache/nixpkgs-review/pr-457188]$ ./results/wash-cli-aarch64-darwin/bin/wash --version
wash 1.0.0-beta.10
```

you could add a versionCheckHook here, otherwise LGTM

Reviewed-by: bengsparks <bengsparks@users.noreply.github.com>
