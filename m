From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dune, opaline: remove top-level inherit, modernize
Date: Mon, 09 Feb 2026 09:28:55 +0000
Message-ID: <485689.c3870469186@nixpkgs.nixlore.dev>
In-Reply-To: <485689@nixpkgs.nixlore.dev>
References: <485689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485689#issuecomment-3870469186
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure of `pkgsStatic.opaline` in the staging branch is related to the switch of OCaml to version 5.4. Thanks for pointing this out. It is unrelated to this PR.
