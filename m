From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.onnxscript: 0.5.7 -> 0.6.2
Date: Tue, 24 Mar 2026 20:50:52 +0000
Message-ID: <503034.rc2984194674@nixpkgs.nixlore.dev>
In-Reply-To: <503034.patch.44d6f8a04f50@nixpkgs.nixlore.dev>
References: <503034@nixpkgs.nixlore.dev> <503034.patch.44d6f8a04f50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503034#discussion_r2984194674
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/onnxscript/default.nix b/pkgs/development/python-modules/onnxscript/default.nix
> @@ -27,187 +26,20 @@
>    tqdm,
>  
>    cudaSupport ? config.cudaSupport,
> -  onnxscript,
>  }:
>  
> -let

Excellent!
