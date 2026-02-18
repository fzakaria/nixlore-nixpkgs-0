From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noctalia-shell: 4.4.3 -> 4.5.0
Date: Wed, 18 Feb 2026 14:14:00 +0000
Message-ID: <491723.rc2822576853@nixpkgs.nixlore.dev>
In-Reply-To: <491723.patch.120c1f963736@nixpkgs.nixlore.dev>
References: <491723@nixpkgs.nixlore.dev> <491723.patch.120c1f963736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491723#discussion_r2822576853
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noctalia-shell/package.nix b/pkgs/by-name/no/noctalia-shell/package.nix

```suggestion
bluetoothSupport ? true,
brightnessctlSupport ? true,
cavaSupport ? true,
cliphistSupport ? true,
```
