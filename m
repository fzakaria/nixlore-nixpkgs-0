From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.skytemple-rust: cleanup, fix for python>=3.14
Date: Mon, 02 Feb 2026 17:25:49 +0000
Message-ID: <485880.r3740903473@nixpkgs.nixlore.dev>
In-Reply-To: <485880@nixpkgs.nixlore.dev>
References: <485880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485880#pullrequestreview-3740903473
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also tested the relevant part of skytemple. Works fine.

Still wonder what the benefit of this finalAttrs is compared to rec.

(hmm... Isn’t there supposed to be an "approve change" button? Probably due to the PR already being closed)
