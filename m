From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers/scripts: format with treefmt config
Date: Mon, 12 Oct 2026 06:54:35 +0000
Message-ID: <554512.c6119298015@nixpkgs.nixlore.dev>
In-Reply-To: <554512@nixpkgs.nixlore.dev>
References: <554512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554512#issuecomment-6119298015
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's annoying enough for me to have to start up a new nix-shell with nixfmt every time I want to regenerate hackage packages ever since nixfmt is not available in the nixpkgs dev shell anymore. So let's do this and if a problem is reported later, we can always fix / switch again.
