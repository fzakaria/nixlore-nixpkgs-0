From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] maintainers/teams: document evolution and split of cuda team
Date: Thu, 05 Nov 2026 01:25:01 +0000
Message-ID: <583373.rc4475478429@nixpkgs.nixlore.dev>
In-Reply-To: <583373.patch.e00d0cf73920@nixpkgs.nixlore.dev>
References: <583373@nixpkgs.nixlore.dev> <583373.patch.e00d0cf73920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583373#discussion_r4475478429
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -180,6 +180,23 @@ with lib.maintainers;
> [...]
> +
> +    # github = "cuda-maintainers";
> +
> +    members = [
> +      SomeoneSerge
> +    ];
> +    # https://discourse.nixos.org/t/announcing-the-nixos-cuda-maintainers-team-and-a-call-for-maintainers/18074
> +    scope = "Supporting GPU-Accelerated Scientific Computing";

I've been told that Huawei Ascend is a good candidate and is available on eBay.
