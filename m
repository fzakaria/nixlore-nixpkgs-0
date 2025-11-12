From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nim: remove nim1 EOL
Date: Wed, 12 Nov 2025 15:07:15 +0000
Message-ID: <460946.rc2518683429@nixpkgs.nixlore.dev>
In-Reply-To: <460946.rc2518633964@nixpkgs.nixlore.dev>
References: <460946@nixpkgs.nixlore.dev> <460946.rc2518633964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460946#discussion_r2518683429
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -108,6 +108,8 @@
>  
>  - `cudaPackages.cudatoolkit-legacy-runfile` has been removed.
>  
> +- `nim1` and respective aliases has been removed due to EOL, please use nim.

Not really, as nim versions it stuff as main and patch release after patch release it's eol.

Please see https://nim-lang.org/blog.html
