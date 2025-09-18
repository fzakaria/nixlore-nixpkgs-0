From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rido: init at 0.6.0
Date: Thu, 18 Sep 2025 04:29:36 +0000
Message-ID: <443904.rc2357480170@nixpkgs.nixlore.dev>
In-Reply-To: <443904.patch.a4fb4d0ae9f8@nixpkgs.nixlore.dev>
References: <443904@nixpkgs.nixlore.dev> <443904.patch.a4fb4d0ae9f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443904#discussion_r2357480170
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rido/package.nix b/pkgs/by-name/ri/rido/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    rev = "a1aa36a6108b34d2495256868b3b720170b8c306";
> +    hash = "sha256-welK63Bbckr6/OrA2BQmuVPfYVhkOgBttDnC7BlzP4U=";
> +  };
> +
> +  cargoHash = "sha256-yKr6HW0PaNx1ha6yCuimebEf8oG9K0ug8lX5Gq+Cx9o=";
> +
> +  meta = {
> +    description = "Fetch valid URLs and checksums of Microsoft Operating Systems.";

```suggestion
    description = "Fetch valid URLs and checksums of Microsoft Operating Systems";
```
