From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pahole: 1.30 -> 1.31
Date: Mon, 01 Dec 2025 02:18:04 +0000
Message-ID: <460660.c3594244738@nixpkgs.nixlore.dev>
In-Reply-To: <460660@nixpkgs.nixlore.dev>
References: <460660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460660#issuecomment-3594244738
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> staging is always a pain to test, and the default kernel config is way too big for me/I still haven't figured out how to override the config with a minimal one, so unless someone knows how to get tests to re-run I'd say we probably can merge this and hope for the best...?

Now 25.11 branched out (probably have been the case for a while actually) I'm just going to go with this, let's try if I can... (or will that get refused because test failed?)
@NixOS/nixpkgs-merge-bot merge
