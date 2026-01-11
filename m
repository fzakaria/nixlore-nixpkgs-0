From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaziPlugins: update on 2026-01-10
Date: Sun, 11 Jan 2026 07:56:34 +0000
Message-ID: <478858.c3734205129@nixpkgs.nixlore.dev>
In-Reply-To: <478858@nixpkgs.nixlore.dev>
References: <478858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478858#issuecomment-3734205129
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice if we include the comit diff in the [update script](https://github.com/NixOS/nixpkgs/blob/a2f2fec6ff19f82a17ae4d62e2da14f755fc7339/pkgs/by-name/ya/yazi/plugins/update.py) for each plugin, as that would make it easier to check if they have breaking changes and require testing. Alternatively, perhaps we could create a minimal test for each one?
