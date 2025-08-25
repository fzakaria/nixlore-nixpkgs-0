From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roslyn: 4.2.0 -> 4.14.0
Date: Mon, 25 Aug 2025 00:12:04 +0000
Message-ID: <436407.rc2296866567@nixpkgs.nixlore.dev>
In-Reply-To: <436407.rc2296648705@nixpkgs.nixlore.dev>
References: <436407@nixpkgs.nixlore.dev> <436407.rc2296648705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436407#discussion_r2296866567
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roslyn/deps.json b/pkgs/by-name/ro/roslyn/deps.json
> @@ -1,1022 +1,410 @@
> [...]
> +    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/microsoft.netcore.app.ref/8.0.19/microsoft.netcore.app.ref.8.0.19.nupkg"
>    },
>    {
>      "pname": "Microsoft.NETCore.App.Runtime.linux-arm64",
> -    "version": "3.1.32",
> -    "sha256": "13pcn74z1swz73s72zjl07f118j35wacnzgk7kbjqn83nwgqdgvq",
> -    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/microsoft.netcore.app.runtime.linux-arm64/3.1.32/microsoft.netcore.app.runtime.linux-arm64.3.1.32.nupkg"
> +    "version": "8.0.19",

I had to follow your 2nd suggestion.
