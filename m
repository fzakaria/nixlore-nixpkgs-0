From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/continuwuity: remove user & group options
Date: Wed, 02 Dec 2026 15:57:34 +0000
Message-ID: <591420.c7351213791@nixpkgs.nixlore.dev>
In-Reply-To: <591420@nixpkgs.nixlore.dev>
References: <591420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591420#issuecomment-7351213791
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Edit: I'd be fine with removing the group option when systemd socket activation (https://forgejo.ellis.link/continuwuation/continuwuity/issues/2087) is implemented

Oh thanks! That reminds me, I was experimenting with what seercat started with to reduce the number of special cases in the PR. Completely forgot about that after bringing it up: https://forgejo.ellis.link/continuwuation/continuwuity/pulls/2095#issuecomment-34312.
