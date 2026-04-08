From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obdautodoctor: init at 5.1.8
Date: Wed, 08 Apr 2026 22:28:06 +0000
Message-ID: <500692.rc3054518566@nixpkgs.nixlore.dev>
In-Reply-To: <500692.patch.224ac92e9aec@nixpkgs.nixlore.dev>
References: <500692@nixpkgs.nixlore.dev> <500692.patch.224ac92e9aec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500692#discussion_r3054518566
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obdautodoctor/package.nix b/pkgs/by-name/ob/obdautodoctor/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +        "Qt"
> +        "Utility"
> +      ];
> +    })
> +  ];
> +
> +  meta = {
> +    description = "Diagnose problems, reset the Check Engine Light, and monitor your car's performance with ease.";

```suggestion
    description = "Diagnose problems, reset the Check Engine Light, and monitor your car's performance with ease";
```
