From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo: remove runtime references to cargo-bootstrap
Date: Thu, 16 Apr 2026 05:20:49 +0000
Message-ID: <510169.c4257556739@nixpkgs.nixlore.dev>
In-Reply-To: <510169@nixpkgs.nixlore.dev>
References: <510169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510169#issuecomment-4257556739
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm inclined to add `disallowedReferences` to `rustc.nix` as well but I don't want to rebuild that at the moment to check my work, so I haven't.
