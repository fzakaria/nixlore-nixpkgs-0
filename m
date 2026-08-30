From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/spice-vdagent: Fix desktop resize with user service
Date: Sun, 30 Aug 2026 18:36:33 +0000
Message-ID: <542968.r5061596834@nixpkgs.nixlore.dev>
In-Reply-To: <542968@nixpkgs.nixlore.dev>
References: <542968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542968#pullrequestreview-5061596834
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.
Tested successfully, this fixes resizing.
Confirmed the service is [the same as defined upstream](https://gitlab.freedesktop.org/spice/linux/vd_agent/-/blob/master/data/spice-vdagent.service?ref_type=heads).

Reviewed-by: theCapypara <theCapypara@users.noreply.github.com>
