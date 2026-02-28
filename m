From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-user-chroot: init
Date: Sat, 28 Feb 2026 20:03:04 +0000
Message-ID: <495286.rc2867835577@nixpkgs.nixlore.dev>
In-Reply-To: <495286.patch.2450408b8cb1@nixpkgs.nixlore.dev>
References: <495286@nixpkgs.nixlore.dev> <495286.patch.2450408b8cb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495286#discussion_r2867835577
X-GitHub-Login: eveeifyeve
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

CC @Artturin & @tomberek to confirm if they want to maintain this here.
