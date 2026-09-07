From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/linkding: add options to configure process and thread counts
Date: Mon, 07 Sep 2026 07:41:41 +0000
Message-ID: <541090.r5129304659@nixpkgs.nixlore.dev>
In-Reply-To: <541090@nixpkgs.nixlore.dev>
References: <541090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541090#pullrequestreview-5129304659
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is fine for now. Consider moving it over to `services.uwsgi` at some point to deduplicate the extra config.

Reviewed-by: h7x4 <h7x4@users.noreply.github.com>
