From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] gtk-engine-murrine: drop with all themes
Date: Wed, 22 Jul 2026 18:00:30 +0000
Message-ID: <544598.c5049632534@nixpkgs.nixlore.dev>
In-Reply-To: <544598@nixpkgs.nixlore.dev>
References: <544598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544598#issuecomment-5049632534
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea, that's fair enough. I'm not a maintainer or a user of any of these packages so I'm not affected, just wanted to bring up the possibility of it. Removing gtk-engine-murrine from the inputs and seeing if they build seems like it'd be possible to automate though? Might look to see if there already exists tooling for this since I don't imagine this will be the last time a package with lots of dependents that use it optionally get dropped.
