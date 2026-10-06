From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] karedi: init at 1.8.0
Date: Tue, 06 Oct 2026 10:33:01 +0000
Message-ID: <513801.rc4194224093@nixpkgs.nixlore.dev>
In-Reply-To: <513801.patch.07a545fbb8e9@nixpkgs.nixlore.dev>
References: <513801@nixpkgs.nixlore.dev> <513801.patch.07a545fbb8e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513801#discussion_r4194224093
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -18317,6 +18317,11 @@
>      githubId = 3579600;
>      name = "Jacob Moody";
>    };
> +  mooses = {
> +    name = "Remu Salminen";
> +    github = "RemuSalminen";
> +    githubId = 85031022;
> +  };

It's not a requirement, but having a handle in the maintainer list that's completely different to the handle you're using on GitHub is likely to cause some confusion.
