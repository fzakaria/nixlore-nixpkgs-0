From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] greenlight: init at 3.8.2.4; nixos/greenlight: init
Date: Tue, 01 Sep 2026 20:50:55 +0000
Message-ID: <550046.rc3908323009@nixpkgs.nixlore.dev>
In-Reply-To: <550046.patch.24673210d004@nixpkgs.nixlore.dev>
References: <550046@nixpkgs.nixlore.dev> <550046.patch.24673210d004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550046#discussion_r3908323009
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/greenlight.nix b/nixos/modules/services/web-apps/greenlight.nix
> @@ -0,0 +1,574 @@
> [...]
> +          };
> +        };
> +      };
> +      default = { };
> +      description = ''
> +        Extra configuration options to append or override.
> +        For available and default option values see
> +        [upstream configuration file](https://www.openproject.org/docs/installation-and-operations/configuration/environment/).

wrong link?
