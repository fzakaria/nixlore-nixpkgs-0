From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stash: build fix -> pinned buildGoModule to version 1.26
Date: Wed, 11 Nov 2026 22:13:18 +0000
Message-ID: <586418.r5865990466@nixpkgs.nixlore.dev>
In-Reply-To: <586418@nixpkgs.nixlore.dev>
References: <586418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586418#pullrequestreview-5865990466
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, build does indeed fail with 1.27, but no clear error message. Quite weird. Thanks for making an upstream issue.

Reviewed-by: GraysonTinker <GraysonTinker@users.noreply.github.com>
