From: "lukas-sgx" <lukas-sgx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanoboyadvance: 1.8.2 -> 1.8.3
Date: Sat, 04 Jul 2026 07:44:44 +0000
Message-ID: <538223.rc3522794609@nixpkgs.nixlore.dev>
In-Reply-To: <538223.rc3522685584@nixpkgs.nixlore.dev>
References: <538223@nixpkgs.nixlore.dev> <538223.rc3522685584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538223#discussion_r3522794609
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nanoboyadvance/package.nix b/pkgs/by-name/na/nanoboyadvance/package.nix
> @@ -1,15 +1,18 @@
>  {
>    lib,
>    stdenv,
> +  fetchFromCodeberg,
>    fetchFromGitHub,

https://github.com/user-attachments/assets/b9569337-8667-435f-a57d-70a2bc834a1e

fetchFromGithub is used !
