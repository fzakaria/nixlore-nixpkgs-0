From: "spk" <spk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] platformsh: 5.0.23 -> 5.1.1
Date: Fri, 17 Oct 2025 09:56:06 +0000
Message-ID: <452533.c3414719986@nixpkgs.nixlore.dev>
In-Reply-To: <452533@nixpkgs.nixlore.dev>
References: <452533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452533#issuecomment-3414719986
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

client update is needed to at least [5.3.0](https://github.com/platformsh/cli/releases/tag/5.3.0) due to external api breakage, without it some things might break on the platformsh CLI
