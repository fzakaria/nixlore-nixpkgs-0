From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpmConfigHook: strip pnpm install state from outputs
Date: Sat, 29 Aug 2026 18:51:02 +0000
Message-ID: <556271.rc3887380332@nixpkgs.nixlore.dev>
In-Reply-To: <556271.rc3887236270@nixpkgs.nixlore.dev>
References: <556271@nixpkgs.nixlore.dev> <556271.rc3887236270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556271#discussion_r3887380332
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/redirects.json b/doc/redirects.json
> @@ -3837,6 +3837,9 @@
>    "javascript-pnpm": [
>      "index.html#javascript-pnpm"
>    ],
> +  "javascript-pnpm-pnpmConfigHook": [
> +    "index.html#javascript-pnpm-pnpmConfigHook"

I'd be tempted to copy the
