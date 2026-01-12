From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azahar: support org.gtk.Settings.FileChooser
Date: Mon, 12 Jan 2026 15:29:11 +0000
Message-ID: <478648.c3739141065@nixpkgs.nixlore.dev>
In-Reply-To: <478648@nixpkgs.nixlore.dev>
References: <478648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478648#issuecomment-3739141065
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems to be stuck on the passthru tests for darwin.

If you mean the PR checks then don't worry about them, darwin runners take a long time. Also I just realized that azahar is [broken on darwin](https://hydra.nixos.org/build/318783860) anyway.

> What would be the proper action to fix this and merge?

Just wait. We need a committer to approve this PR.
