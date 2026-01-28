From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windows10 theme
Date: Wed, 28 Jan 2026 02:09:54 +0000
Message-ID: <484334.rc2734554625@nixpkgs.nixlore.dev>
In-Reply-To: <484334.patch.5e7796686b53@nixpkgs.nixlore.dev>
References: <484334@nixpkgs.nixlore.dev> <484334.patch.5e7796686b53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484334#discussion_r2734554625
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/windows10-theme/package.nix b/pkgs/by-name/wi/windows10-theme/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  '';
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  meta = {
> +    description = "Windows 10 Light theme for Linux (GTK)";
> +    homepage = "http://b00merang.weebly.com/windows-10.html";

This url returns 404
