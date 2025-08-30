From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: Apply patch to fix endianess detection
Date: Sat, 30 Aug 2025 15:06:20 +0000
Message-ID: <437668.c3239328039@nixpkgs.nixlore.dev>
In-Reply-To: <437668@nixpkgs.nixlore.dev>
References: <437668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437668#issuecomment-3239328039
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais 
Upstream says they don't support cross-compilation https://trac.nginx.org/nginx/ticket/2240

In here they're also pretty hostile towards cross-compilation https://trac.nginx.org/nginx/ticket/1928#comment:9

That dev quit the project in 2024 https://arstechnica.com/information-technology/2024/02/nginx-key-developer-starts-a-freenginx-fork-after-dispute-with-parent-firm/ so maybe it's different now
