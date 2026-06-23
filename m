From: "Lubsch" <Lubsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-patina: init at 1.7.0
Date: Tue, 23 Jun 2026 02:07:40 +0000
Message-ID: <530825.rc3456564783@nixpkgs.nixlore.dev>
In-Reply-To: <530825.rc3450401696@nixpkgs.nixlore.dev>
References: <530825@nixpkgs.nixlore.dev> <530825.rc3450401696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530825#discussion_r3456564783
X-GitHub-Login: Lubsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -16118,6 +16147,11 @@
>      githubId = 83420438;
>      name = "Lewis";
>    };
> +  lubsch = {
> +    github = "lubsch";
> +    githubId = 33580245;
> +    name = "Benjamin Lohmar";
> +  };

Thanks for your review! I don't actually use PGP signing but I sign using an SSH key. There don't seem to be other maintainers in the list with an SSH fingerprint added. If it's frowned upon to sign your commits but not specify it in the list I could recommit unsigned. If it doesn't really matter, I'd let it be as it is.
