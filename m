From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] umbriel, xdg-desktop-portal-umbriel, nixos/umbriel: init
Date: Sat, 22 Aug 2026 01:01:35 +0000
Message-ID: <555208.r4998371290@nixpkgs.nixlore.dev>
In-Reply-To: <555208@nixpkgs.nixlore.dev>
References: <555208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555208#pullrequestreview-4998371290
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

along with the stuff i commented, i think we can add `doCheck` to run the meson tests, and i wonder if we should add a nixos module as part of this pr? since the package itself isn't really usable directly
