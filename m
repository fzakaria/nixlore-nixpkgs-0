From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] various: update changelogs (trivial cases)
Date: Thu, 30 Apr 2026 02:14:06 +0000
Message-ID: <514568.rc3165271888@nixpkgs.nixlore.dev>
In-Reply-To: <514568.patch.e26464f08a93@nixpkgs.nixlore.dev>
References: <514568@nixpkgs.nixlore.dev> <514568.patch.e26464f08a93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514568#discussion_r3165271888
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
> @@ -308,7 +308,7 @@ stdenv.mkDerivation (finalAttrs: {
>    meta = {
>      description = "Implementation of the SSH protocol${extraDesc}";
>      homepage = "https://www.openssh.com/";
> -    changelog = "https://www.openssh.com/releasenotes.html";
> +    changelog = "https://www.openssh.org/releasenotes.html";

.
