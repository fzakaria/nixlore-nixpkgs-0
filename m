From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] various: buildGo125Module -> buildGoModule where trivial
Date: Thu, 27 Aug 2026 22:32:45 +0000
Message-ID: <557134.c5445993674@nixpkgs.nixlore.dev>
In-Reply-To: <557134@nixpkgs.nixlore.dev>
References: <557134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557134#issuecomment-5445993674
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`go-camo` was just `__darwinAllowLocalNetworking`, which i've now enabled. `gitlab-container-registry` i'm not sure; i'm not able to reproduce it on the community builder.
