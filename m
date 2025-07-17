From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] .github/PULL_REQUEST_TEMPLATE: shorten
Date: Thu, 17 Jul 2025 09:13:10 +0000
Message-ID: <425831.rc2212795445@nixpkgs.nixlore.dev>
In-Reply-To: <425831.rc2211370416@nixpkgs.nixlore.dev>
References: <425831@nixpkgs.nixlore.dev> <425831.rc2211370416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425831#discussion_r2212795445
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -1,51 +1,41 @@
> [...]
> +- [Nixpkgs 25.11 Release Notes][nixpkgs-25.11]
> +  - [ ] Package update: when the change is major or breaking.
> +- [NixOS 25.11 Release Notes][nixos-25.11]
> +  - [ ] Module addition: when adding a new NixOS module.
> +  - [ ] Module update: when the change is significant.
> +- [ ] Fits [CONTRIBUTING.md][A], [pkgs/README.md][B], [maintainers/README.md][C] and others READMEs.
> +
> +[1]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests

> I appreciate it is hard to balance brevity with uniqueness, though. E.g. naming this `[nixos-sec-nixos-tests]` is probably ok, but it's definitely more verbose than `[1]`.

I'm just using shorthand syntax here, too: `[NixOS tests]` is enough.
