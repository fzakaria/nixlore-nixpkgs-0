From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Wed, 11 Mar 2026 16:53:29 +0000
Message-ID: <494583.rc2919683182@nixpkgs.nixlore.dev>
In-Reply-To: <494583.rc2907510465@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev> <494583.rc2907510465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#discussion_r2919683182
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/python-env.nix b/pkgs/by-name/ce/ceph/python-env.nix
> @@ -0,0 +1,50 @@
> +{
> +  ceph-python,
> +  ceph-python-common,
> +}:
> +
> +# TODO: split this off in build and runtime environment

Okay, nice!
