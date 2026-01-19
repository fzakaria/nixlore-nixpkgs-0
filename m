From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nidhogg-nvim: move to non-generated
Date: Mon, 19 Jan 2026 09:12:53 +0000
Message-ID: <481439.r3677055173@nixpkgs.nixlore.dev>
In-Reply-To: <481439@nixpkgs.nixlore.dev>
References: <481439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481439#pullrequestreview-3677055173
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> Our new updater will support only GitHub plugins, so we move everything to `non-generated`

You are talking about https://github.com/NixOS/nixpkgs/pull/380691?

AFAIK, we have still not reached a consensus on whether it was desirable to move to your solution. Hence, we should not conduct migrations before agreeing on merging #480691.
