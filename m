From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cuda-bindings: init at 13.3.1 for CUDA 13.3
Date: Sun, 21 Jun 2026 22:01:29 +0000
Message-ID: <528792.c4763419052@nixpkgs.nixlore.dev>
In-Reply-To: <528792@nixpkgs.nixlore.dev>
References: <528792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528792#issuecomment-4763419052
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine when settings `cudaPackages = cudaPackages_13_3`:
```
/nix/store/sbf0sxvwnn771jvn4ydbnxhbd4b6lh7y-python3.13-cuda-bindings-13.3.1
```
