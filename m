From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins.dprint-plugin-json: 0.20.0 -> 0.21.0
Date: Mon, 20 Oct 2025 17:05:44 +0000
Message-ID: <453857.c3422997113@nixpkgs.nixlore.dev>
In-Reply-To: <453857@nixpkgs.nixlore.dev>
References: <453857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453857#issuecomment-3422997113
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All the dprint plugins have only me listed as the maintainer, https://github.com/NixOS/nixpkgs/blob/0274b441515c91f499c5713a40a24e36faeb0134/pkgs/by-name/dp/dprint/plugins/default.nix#L19

Whereas the dprint package has me, @kachick and @khrj as maintainers. Previously there were no review for requests for dprint-plugins. eg. https://github.com/NixOS/nixpkgs/pull/448589 but since recently all dprint maintainers get pinged.

I guess moving the plugins outside `by-name/dprint` is what kachick is asking for.
