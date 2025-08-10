From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evcxr: added Maintainer, __structuredAttrs, strictDeps,functional jupyter-kernel
Date: Sun, 10 Aug 2025 21:34:06 +0000
Message-ID: <432632.c3172908062@nixpkgs.nixlore.dev>
In-Reply-To: <432632@nixpkgs.nixlore.dev>
References: <432632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432632#issuecomment-3172908062
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While building evcxr, you need to tell it, what you want from it. the already in nixpkgs included evcxr package builds the repl. This package declaration builds the evcxr-jupyter kernel.
