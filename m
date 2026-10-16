From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tytanic: improve package file structure and add maintainers
Date: Fri, 16 Oct 2026 20:58:23 +0000
Message-ID: <485667.rc4299284284@nixpkgs.nixlore.dev>
In-Reply-To: <485667.patch.b7ecb2872c34@nixpkgs.nixlore.dev>
References: <485667@nixpkgs.nixlore.dev> <485667.patch.b7ecb2872c34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485667#discussion_r4299284284
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -29539,6 +29551,11 @@
>      name = "tincotema";
>      keys = [ { fingerprint = "F9D5 F663 E497 5CB1 66B5  FEA2 A961 39D7 C110 556C"; } ];
>    };
> +  tingerrr = {
> +    name = "Erik";
> +    github = "tingerrr";
> +    githubId = 137803093;
> +  };

@tingerrr Could you please check and approve these changes? I wouldn't feel comfortable merging your maintainers entry without your explicit approval.
