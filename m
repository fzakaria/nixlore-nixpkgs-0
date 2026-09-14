From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fish: use structuredAttrs instead of passAsFile
Date: Mon, 14 Sep 2026 11:29:04 +0000
Message-ID: <563166.r5197060726@nixpkgs.nixlore.dev>
In-Reply-To: <563166@nixpkgs.nixlore.dev>
References: <563166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563166#pullrequestreview-5197060726
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff looks good, and how exactly we pass data to the formatter doesn't truly matter as this is effectively an internal utility used only by the module. Thank you for improving this.

Reviewed-by: SigmaSquadron <SigmaSquadron@users.noreply.github.com>
