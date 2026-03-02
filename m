From: "Verantor" <Verantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nautilus-admin-gtk4: init at 1.2.0
Date: Mon, 02 Mar 2026 08:48:48 +0000
Message-ID: <489094.rc2871203623@nixpkgs.nixlore.dev>
In-Reply-To: <489094.rc2869786757@nixpkgs.nixlore.dev>
References: <489094@nixpkgs.nixlore.dev> <489094.rc2869786757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489094#discussion_r2871203623
X-GitHub-Login: Verantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nautilus-admin-gtk4/package.nix b/pkgs/by-name/na/nautilus-admin-gtk4/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Extension for Nautilus to do administrative operations";
> +    homepage = "https://github.com/MacTavishAO/nautilus-admin-gtk4";
> +    license = licenses.gpl3;
> +    platforms = platforms.linux;
> +    maintainers = [ ];

First of all, thank you for your response and I guess I can be added as a maintainer.
