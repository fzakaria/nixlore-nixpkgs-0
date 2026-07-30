From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pystalk: init at 0.9.1
Date: Thu, 30 Jul 2026 21:46:08 +0000
Message-ID: <547337.rc3686457098@nixpkgs.nixlore.dev>
In-Reply-To: <547337.patch.cecdabff092b@nixpkgs.nixlore.dev>
References: <547337@nixpkgs.nixlore.dev> <547337.patch.cecdabff092b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547337#discussion_r3686457098
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pystalk/default.nix b/pkgs/development/python-modules/pystalk/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  meta = {
> +    description = "Simple Python Beanstalkd client";
> +    homepage = "https://github.com/easypost/pystalk";
> +    license = lib.licenses.isc;
> +    maintainers = with lib.maintainers; [ jbcrail ];
> +  };
> +}

```suggestion
})
```
