From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dlib: 20.0 -> 20.0.1
Date: Tue, 18 Aug 2026 22:47:40 +0000
Message-ID: <504852.c5335067340@nixpkgs.nixlore.dev>
In-Reply-To: <504852@nixpkgs.nixlore.dev>
References: <504852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504852#issuecomment-5335067340
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't been able to identify the underlying issue yet, but this PR might have broken netdata on loongarch64: https://hydra.nix4loong.cn/job/nixpkgs/unstable-next/netdata
