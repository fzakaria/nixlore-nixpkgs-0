From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeno: init at 2.0.15
Date: Thu, 18 Sep 2025 04:28:51 +0000
Message-ID: <443941.rc2357479358@nixpkgs.nixlore.dev>
In-Reply-To: <443941.patch.4238e9a06934@nixpkgs.nixlore.dev>
References: <443941@nixpkgs.nixlore.dev> <443941.patch.4238e9a06934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443941#discussion_r2357479358
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zeno/package.nix b/pkgs/by-name/ze/zeno/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  meta = {
> +    description = "State-of-the-art web crawler";
> +    longDescription = ''
> +      Zeno is a web crawler designed to operate wide crawls or to simply
> +      archive one web page. Zeno's key concepts are: portability,
> +      performance, simplicity. With an emphasis on performance.
> +    '';

homepage?
