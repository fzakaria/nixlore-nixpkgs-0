From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.94.2 -> 1.96.2
Date: Wed, 18 Mar 2026 19:26:33 +0000
Message-ID: <501105.c4085067907@nixpkgs.nixlore.dev>
In-Reply-To: <501105@nixpkgs.nixlore.dev>
References: <501105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501105#issuecomment-4085067907
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, looks like there's one more thing I need to this `buildGoModule.override { go = go_1_26; }` business on...
