From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: use setupHook attribute on zig derivation
Date: Wed, 24 Dec 2025 04:40:37 +0000
Message-ID: <473413.rc2644777285@nixpkgs.nixlore.dev>
In-Reply-To: <473413.rc2643697797@nixpkgs.nixlore.dev>
References: <473413@nixpkgs.nixlore.dev> <473413.rc2643697797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473413#discussion_r2644777285
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/redirects.json b/doc/redirects.json
> @@ -2710,17 +2710,17 @@
> [...]
> -    "index.html#zig-hook-variables-controlling"
> +  "zig-variables-controlling": [
> +    "index.html#zig-variables-controlling"
>    ],
> -  "zig-hook-exclusive-variables": [
> -    "index.html#zig-hook-exclusive-variables"
> +  "zig-exclusive-variables": [
> +    "index.html#zig-exclusive-variables"

thanks! this should be addressed
