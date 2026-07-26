From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agevault: init at 1.1.1
Date: Sun, 26 Jul 2026 18:38:41 +0000
Message-ID: <459756.rc3653158222@nixpkgs.nixlore.dev>
In-Reply-To: <459756.rc2637681781@nixpkgs.nixlore.dev>
References: <459756@nixpkgs.nixlore.dev> <459756.rc2637681781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459756#discussion_r3653158222
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -24676,6 +24676,12 @@
> [...]
>      keys = [ { fingerprint = "F246 425A 7650 6F37 0552  BA8D DEA9 C405 09D9 65F5"; } ];
>    };
> +  srghma = {
> +    email = "srghma@gmail.com";
> +    github = "srghma";
> +    githubId = 219769217;
> +    name = "Serhii Khoma";
> +  };

The commit message for that commit should also be: `maintainers: add srghma`
