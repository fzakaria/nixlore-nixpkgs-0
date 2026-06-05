From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groff: set meta.mainProgram
Date: Fri, 05 Jun 2026 12:58:28 +0000
Message-ID: <528390.c4631740328@nixpkgs.nixlore.dev>
In-Reply-To: <528390@nixpkgs.nixlore.dev>
References: <528390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528390#issuecomment-4631740328
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently `meta.mainProgram` gets exposed as `env.NIX_MAIN_PROGRAM`, this is surprising to me. Will change base branch.
