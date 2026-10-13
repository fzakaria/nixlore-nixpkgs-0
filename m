From: "flaviut" <flaviut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdma-core: fix Python discovery when cross compiling
Date: Tue, 13 Oct 2026 16:26:56 +0000
Message-ID: <572620.c6150199888@nixpkgs.nixlore.dev>
In-Reply-To: <572620@nixpkgs.nixlore.dev>
References: <572620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572620#issuecomment-6150199888
X-GitHub-Login: flaviut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can see that approach as well, but I thought of this change as a patch that will be upstreamed. With that framing, I prefer this approach since it leaves the Nix code unchanged once upstream accepts the patch.
