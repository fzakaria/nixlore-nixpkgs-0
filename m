From: "b1tflyyyy" <b1tflyyyy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_7_2.nvidia_x11
Date: Tue, 22 Sep 2026 06:18:06 +0000
Message-ID: <554125.c5772049355@nixpkgs.nixlore.dev>
In-Reply-To: <554125@nixpkgs.nixlore.dev>
References: <554125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554125#issuecomment-5772049355
X-GitHub-Login: b1tflyyyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like the fix would be to update nvidia-open to 610.57.04 or higher on NixOS 26.05: https://github.com/NVIDIA/open-gpu-kernel-modules/pull/1227#issuecomment-5181065697

Yes, nvidia-open 610.57.04 has the fixes.
