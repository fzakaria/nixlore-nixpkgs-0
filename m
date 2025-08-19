From: "onnimonni" <onnimonni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ohsome-planet: init at 1.1.0
Date: Tue, 19 Aug 2025 10:19:11 +0000
Message-ID: <433363.rc2284804676@nixpkgs.nixlore.dev>
In-Reply-To: <433363.rc2275579131@nixpkgs.nixlore.dev>
References: <433363@nixpkgs.nixlore.dev> <433363.rc2275579131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433363#discussion_r2284804676
X-GitHub-Login: onnimonni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oh/ohsome-planet/package.nix b/pkgs/by-name/oh/ohsome-planet/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    description = "Tool to transform OSM (history) PBF files into GeoParquet";
> +    homepage = "https://github.com/GIScience/ohsome-planet";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [
> +      onnimonni
> +    ];
> +    platforms = platforms.all;
> +  };

Thanks a lot for all of these. I added you as a co-author to the Pull-Request 💯
