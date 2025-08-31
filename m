From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clippy: fix cross linting
Date: Sun, 31 Aug 2025 18:27:36 +0000
Message-ID: <434028.c3240324060@nixpkgs.nixlore.dev>
In-Reply-To: <434028@nixpkgs.nixlore.dev>
References: <434028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434028#issuecomment-3240324060
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we not just set SYSROOT in the wrapper for cargo-clippy as well?
