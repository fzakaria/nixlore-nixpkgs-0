From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: add intel gpu docs
Date: Tue, 14 Oct 2025 23:25:47 +0000
Message-ID: <452052.rc2430736785@nixpkgs.nixlore.dev>
In-Reply-To: <452052.rc2430722873@nixpkgs.nixlore.dev>
References: <452052@nixpkgs.nixlore.dev> <452052.rc2430722873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452052#discussion_r2430736785
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/README.md b/pkgs/applications/networking/cluster/k3s/README.md
> @@ -9,6 +9,7 @@ K3s is a simplified [Kubernetes](https://wiki.nixos.org/wiki/Kubernetes) version
>  ## Configuration Examples
>  
>  * [Nvidia GPU Passthru](docs/examples/NVIDIA.md)
> +* [Intel Discrete GPU Passthru](docs/examples/INTEL.md)

Does this work? https://github.com/NixOS/nixpkgs/compare/64d37a09ba98176a256f41ddc594a6eb814df2bd..fbe127d6418372cfcfbd080fe0a2ecc0e7aeb626
