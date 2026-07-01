From: "mert-kurttutan" <mert-kurttutan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tt-perf-report: init at 1.2.4
Date: Wed, 01 Jul 2026 10:59:10 +0000
Message-ID: <533431.rc3505284112@nixpkgs.nixlore.dev>
In-Reply-To: <533431.rc3505238329@nixpkgs.nixlore.dev>
References: <533431@nixpkgs.nixlore.dev> <533431.rc3505238329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533431#discussion_r3505284112
X-GitHub-Login: mert-kurttutan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tt-perf-report/default.nix b/pkgs/development/python-modules/tt-perf-report/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    wheel
> +  ];
> +
> +  dependencies = [
> +    matplotlib
> +    pandas
> +  ];
> +

done
