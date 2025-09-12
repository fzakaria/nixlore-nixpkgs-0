From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audiomatch: init at 0.2.2
Date: Fri, 12 Sep 2025 11:09:54 +0000
Message-ID: <442049.rc2343875783@nixpkgs.nixlore.dev>
In-Reply-To: <442049.patch.4fc541174f30@nixpkgs.nixlore.dev>
References: <442049@nixpkgs.nixlore.dev> <442049.patch.4fc541174f30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442049#discussion_r2343875783
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -14345,6 +14345,12 @@
>      githubId = 4701504;
>      name = "James Robinson";
>    };
> +  leha44581 = {
> +    email = "leha55481@gmail.com";
> +    github = "Leha44581";
> +    githubID = 70238465;

```suggestion
    githubId = 70238465;
```
A small change, since `githubID` is not a valid option.
