From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] disktui: init at 1.2.0
Date: Fri, 05 Dec 2025 01:56:13 +0000
Message-ID: <467941.rc2591156803@nixpkgs.nixlore.dev>
In-Reply-To: <467941.patch.49ffc74465e7@nixpkgs.nixlore.dev>
References: <467941@nixpkgs.nixlore.dev> <467941.patch.49ffc74465e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467941#discussion_r2591156803
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/disktui/package.nix b/pkgs/by-name/di/disktui/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "TUI for disk management on Linux";
> +    homepage = "https://github.com/Maciejonos/disktui";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ Inarizxc ];
> +  };
> +}

```suggestion
})
```
