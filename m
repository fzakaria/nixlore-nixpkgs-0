From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/(pretalx): Add mail password from file
Date: Sun, 01 Feb 2026 14:56:50 +0000
Message-ID: <485942.c3831160892@nixpkgs.nixlore.dev>
In-Reply-To: <485942@nixpkgs.nixlore.dev>
References: <485942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485942#issuecomment-3831160892
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is already possible to configure safely via [`services.pretix.environmentFile`](https://search.nixos.org/options?channel=25.11&show=services.pretix.environmentFile&query=pretix.env).
