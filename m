From: "Scandiravian" <Scandiravian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mdbook-linkcheck2: init at 0.12.0
Date: Wed, 04 Mar 2026 13:22:34 +0000
Message-ID: <491741.c3997521615@nixpkgs.nixlore.dev>
In-Reply-To: <491741@nixpkgs.nixlore.dev>
References: <491741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491741#issuecomment-3997521615
X-GitHub-Login: Scandiravian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not an expert here, but I believe due to rebuilding nix (and therefore all VM tests) this should target `staging-nixos`, not `staging`?
> 
> Otherwise LGTM!

You are completely right. I had misread the `CONTRIBUTING.md`. I've fixed it now
