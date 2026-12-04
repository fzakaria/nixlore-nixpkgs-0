From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evcxr: added Maintainer, __structuredAttrs, strictDeps,functional jupyter-kernel
Date: Fri, 04 Dec 2026 13:13:09 +0000
Message-ID: <432632.c7412553175@nixpkgs.nixlore.dev>
In-Reply-To: <432632@nixpkgs.nixlore.dev>
References: <432632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432632#issuecomment-7412553175
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The existing `evcxr` package already builds both REPL and Jupyter kernel. Consider adding the Jupyter metadata to the existing package.

That is not correct. The existing `evcxr` only builds the REPL; there are no references to the Jupyter kernel to be found there.
