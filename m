From: "teatwig" <teatwig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayfire: update ecosystem to 0.11.0
Date: Mon, 04 May 2026 17:30:32 +0000
Message-ID: <492535.r4222027725@nixpkgs.nixlore.dev>
In-Reply-To: <492535@nixpkgs.nixlore.dev>
References: <492535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492535#pullrequestreview-4222027725
X-GitHub-Login: teatwig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't use `wf-shell` or any of the plugins, but I'm currently running the updated versions and everything seems to be stable.

I had to patch `doctest` locally (see: https://github.com/NixOS/nixpkgs/issues/514722, waiting for https://github.com/NixOS/nixpkgs/pull/514727 to be merged), so I couldn't do a `nixpkgs-review`.
