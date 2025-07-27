From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] merchant: init at 1.0.5
Date: Sun, 27 Jul 2025 03:03:03 +0000
Message-ID: <428749.rc2233616420@nixpkgs.nixlore.dev>
In-Reply-To: <428749.rc2233615748@nixpkgs.nixlore.dev>
References: <428749@nixpkgs.nixlore.dev> <428749.rc2233615748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428749#discussion_r2233616420
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/merchant/package.nix b/pkgs/by-name/me/merchant/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  meta = {
> +    description = "Clone of the classic terminal UI game Drug Wars";
> +    longDescription = ''
> +      A clone of the classic terminal UI game Drug Wars, but now set
> +      on a merchant ship in the 18th century.
> +    '';
> +    homepage = "https://github.com/samgqroberts/merchant";
> +    license = lib.licenses.unfree;

Will do.  I'm converting this to draft for right now.  Thanks for reviewing!
