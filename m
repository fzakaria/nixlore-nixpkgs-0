From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.morse-driver: init at 1.16.4
Date: Tue, 04 Nov 2025 18:25:58 +0000
Message-ID: <458358.rc2491650365@nixpkgs.nixlore.dev>
In-Reply-To: <458358.patch.94fc1eb10861@nixpkgs.nixlore.dev>
References: <458358@nixpkgs.nixlore.dev> <458358.patch.94fc1eb10861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458358#discussion_r2491650365
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -9612,6 +9612,12 @@
> [...]
>      keys = [ { fingerprint = "5214 2D39 A7CE F8FA 872B  CA7F DE62 E1E2 A614 5556"; } ];
>    };
> +  govindsi = {
> +    email = "govind.sk85@gmail.com";
> +    github = "govindsi";
> +    githubId = 8924200;
> +    name = "Govind Singh";
> +  };

Per CONTRIBUTING.md this should be done in a separate commit.
