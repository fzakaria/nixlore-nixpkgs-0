From: "AristarkhKenebas" <AristarkhKenebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rux: init at 0.3.0
Date: Mon, 06 Jul 2026 11:44:44 +0000
Message-ID: <538690.rc3528557878@nixpkgs.nixlore.dev>
In-Reply-To: <538690.rc3528508712@nixpkgs.nixlore.dev>
References: <538690@nixpkgs.nixlore.dev> <538690.rc3528508712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538690#discussion_r3528557878
X-GitHub-Login: AristarkhKenebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rux/package.nix b/pkgs/by-name/ru/rux/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A fast, compiled, strongly typed, multi-paradigm programming language";
> +    homepage = "https://rux-lang.dev";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [
> +      KirCK

Damn it's hard
