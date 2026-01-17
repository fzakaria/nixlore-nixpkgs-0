From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxKernel.kernels.linux_rt_{5_10, 5_15, 6_1, 6_6): drop; linuxKernel.kernels.linux_rt_{6_12, latest}: init; linuxKernel.kernels.linux_rt_latest: 6.6 -> 6.12
Date: Sat, 17 Jan 2026 09:42:09 +0000
Message-ID: <471091.c3762955925@nixpkgs.nixlore.dev>
In-Reply-To: <471091@nixpkgs.nixlore.dev>
References: <471091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471091#issuecomment-3762955925
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> since Chaotic nyx, seemingly the only place where a collection of such kernels were provided, is now dead

To me that's not a good reason: this strongly looks like a project where people self-inflicted additional maintenance workload by keeping _git versions buildable and to me the way this is written looks like the motivation is ricing and nothing else and I'm not convinced that this is what a distro should base its decisions on.
