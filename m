From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mitmdump: init module
Date: Wed, 07 Oct 2026 12:22:29 +0000
Message-ID: <430912.rc4206803555@nixpkgs.nixlore.dev>
In-Reply-To: <430912.patch.d1a85fa112f9@nixpkgs.nixlore.dev>
References: <430912@nixpkgs.nixlore.dev> <430912.patch.d1a85fa112f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430912#discussion_r4206803555
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mitmdump/manual.md b/nixos/modules/services/networking/mitmdump/manual.md
> @@ -0,0 +1,200 @@
> [...]
> +mitmdump-test1[971]:     Content-Type: text/plain
> +mitmdump-test1[971]:     Content-Length: 5
> +mitmdump-test1[971]:     test1
> +```
> +
> +## Usage {#module-services-mitmdump-usage}
> +
> +Put mitmdump in front of a HTTP server listening on port 8000 on the same machine:

👍
