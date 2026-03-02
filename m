From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-user-chroot: init
Date: Mon, 02 Mar 2026 16:56:35 +0000
Message-ID: <495286.rc2873543098@nixpkgs.nixlore.dev>
In-Reply-To: <495286.rc2867835577@nixpkgs.nixlore.dev>
References: <495286@nixpkgs.nixlore.dev> <495286.rc2867835577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495286#discussion_r2873543098
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-user-chroot/package.nix b/pkgs/by-name/ni/nix-user-chroot/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  meta = {
> +    description = "<TODO add desc>";
> +    homepage = "https://github.com";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [
> +      artturin
> +      tomberek

That's fine. Yes.
