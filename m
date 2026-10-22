From: "jjba23" <jjba23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-uuid: init at 0.9.1
Date: Thu, 22 Oct 2026 17:56:52 +0000
Message-ID: <577375.c6347572770@nixpkgs.nixlore.dev>
In-Reply-To: <577375@nixpkgs.nixlore.dev>
References: <577375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577375#issuecomment-6347572770
X-GitHub-Login: jjba23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @RossSmyth , I understand not everything should be upstreamed. What I notice is that the Guile ecosystem is not well represented in Nix so far and thus I started adding more libraries. I opened some PRs indeed for my own projects, but `guile-uuid` and `guile-dbi` `sqlite`, `postgres`, etc. are not my own, they are well respected Guile projects. I feel like it would be valuable to be able to leverage Nix for building Guile Scheme software
