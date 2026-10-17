From: "Andrew15-5" <Andrew15-5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tytanic: improve package file structure and add maintainers
Date: Sat, 17 Oct 2026 11:44:56 +0000
Message-ID: <485667.rc4302541923@nixpkgs.nixlore.dev>
In-Reply-To: <485667.rc4299381610@nixpkgs.nixlore.dev>
References: <485667@nixpkgs.nixlore.dev> <485667.rc4299381610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485667#discussion_r4302541923
X-GitHub-Login: Andrew15-5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1899,6 +1899,18 @@
> [...]
> +    name = "Andrew Voynov";
> +    github = "Andrew15-5";
> +    githubId = 37143421;
> +    email = "andrewvoynov.b@gmail.com";
> +    matrix = "@andrew15_5:matrix.org";
> +    keys = [
> +      {
> +        fingerprint = "CB7B 1F73 C2AC 56C4 D4D2  D690 1BE9 2DD6 8570 0329";

Right, sorry. I only updated the expiration date locally a while ago. Strange that it still marks new commits as verified. I reuploaded the key.
