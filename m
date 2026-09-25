From: "jairissalo" <jairissalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_7_2.nvidia_x11
Date: Fri, 25 Sep 2026 19:44:08 +0000
Message-ID: <554125.c5838527987@nixpkgs.nixlore.dev>
In-Reply-To: <554125@nixpkgs.nixlore.dev>
References: <554125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554125#issuecomment-5838527987
X-GitHub-Login: jairissalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like it's a fair and expected tradeoff from user perspective.
If someone wants to run _latest kernel and nvidia drivers they sometimes face blocked activation and have to boot to switch to new generation and people running _stable / production / whatever just lag behind in both kernels and drivers.
