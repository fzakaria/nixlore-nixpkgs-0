From: "DuskyElf" <DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voxtype,voxtype-{vulkan,onnx}: init at 0.6.3
Date: Tue, 17 Feb 2026 17:17:15 +0000
Message-ID: <491124.c3915980869@nixpkgs.nixlore.dev>
In-Reply-To: <491124@nixpkgs.nixlore.dev>
References: <491124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491124#issuecomment-3915980869
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > 6.0.0 added a lot of new binaries and you can see [this](https://github.com/peteonrails/voxtype/pull/211) open PR by the creator to bring those to the upstream flake.nix
> 
> I think to avoid blowing up the amount of packages/builds keeping only no gpu / vulkan packages and having the other as optional attributes. That will limit the package to be whisper only (unless recompiled) but if someone wanna try they can always override.

alright, that makes sense
