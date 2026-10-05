From: "ferris-qq" <ferris-qq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dnscrypt-proxy: add setting resolveLocalQueries
Date: Mon, 05 Oct 2026 22:28:51 +0000
Message-ID: <468239.r5421409877@nixpkgs.nixlore.dev>
In-Reply-To: <468239@nixpkgs.nixlore.dev>
References: <468239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468239#pullrequestreview-5421409877
X-GitHub-Login: ferris-qq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for squashing and for updating the description!

I re-ran the evaluation from my review on cded70c4 merged onto current master (aa8de55, no conflicts): all five cases match the "PR + suggestion" column of the table there, and with the option left alone my system's toplevel .drv is unchanged.

Disclosure: tested and drafted with help from Claude Code (Claude Opus 5.5).

Reviewed-by: ferris-qq <ferris-qq@users.noreply.github.com>
