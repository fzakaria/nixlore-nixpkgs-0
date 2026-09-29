From: "paotsaq" <paotsaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] doc/README: refactor and shorten
Date: Tue, 29 Sep 2026 11:58:36 +0000
Message-ID: <567803.rc4133137663@nixpkgs.nixlore.dev>
In-Reply-To: <567803.rc4122542619@nixpkgs.nixlore.dev>
References: <567803@nixpkgs.nixlore.dev> <567803.rc4122542619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567803#discussion_r4133137663
X-GitHub-Login: paotsaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -32,52 +32,32 @@ nix-repl> :doc lib.mapAttrsToList
> [...]
>  
>  ### Testing redirects
>  
>  Once you have a successful build, you can open the relevant HTML (path mentioned above) in a browser along with the anchor, and observe the redirection.
>  
> -Note that if you already loaded the page and *then* input the anchor, you will need to perform a reload.
> -This is because browsers do not re-run client JS code when only the anchor has changed.
> +Note that if you already loaded the page and *then* input the anchor, you will need to perform a reload. This is because browsers do not re-run client JS code when only the anchor has changed.

Absolutely. My bad!
