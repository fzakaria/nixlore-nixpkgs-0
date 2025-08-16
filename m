From: "M3L6H" <M3L6H@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins.volt: fix pname
Date: Sat, 16 Aug 2025 10:53:58 +0000
Message-ID: <434195.c3193581990@nixpkgs.nixlore.dev>
In-Reply-To: <434195@nixpkgs.nixlore.dev>
References: <434195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434195#issuecomment-3193581990
X-GitHub-Login: M3L6H
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nvzone-` prefix was added because most of the plugins had very generic names (see #357120 for discussion). If there is a problem with `pname`, please override it in `overrides.nix`

Sounds good. Will make that change instead.
