From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] maintainers/teams: document evolution and split of cuda team
Date: Wed, 04 Nov 2026 23:25:17 +0000
Message-ID: <583373.rc4474628377@nixpkgs.nixlore.dev>
In-Reply-To: <583373.patch.e00d0cf73920@nixpkgs.nixlore.dev>
References: <583373@nixpkgs.nixlore.dev> <583373.patch.e00d0cf73920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583373#discussion_r4474628377
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -181,6 +181,20 @@ with lib.maintainers;
>  
>    cuda = {
>      github = "cuda-maintainers";
> +    members = [
> +      connorbaker
> +      GaetanLepage
> +      prusnak
> +      samuela

@prusnak @samuela I copypasted this from the previous commit, I suppose I should omit you?
