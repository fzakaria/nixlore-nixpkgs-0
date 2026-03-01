From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: default temp directory to /tmp if too long
Date: Sun, 01 Mar 2026 12:38:53 +0000
Message-ID: <495501.r3872031809@nixpkgs.nixlore.dev>
In-Reply-To: <495501@nixpkgs.nixlore.dev>
References: <495501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495501#pullrequestreview-3872031809
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I hate that we are reintroducing this old hack from `nixos-rebuild-ng`, but if we are going to do this at least let's do it correctly.
