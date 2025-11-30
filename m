From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.legacy_535: 535.261.03 -> 535.274.02
Date: Sun, 30 Nov 2025 20:56:18 +0000
Message-ID: <451618.c3593366522@nixpkgs.nixlore.dev>
In-Reply-To: <451618@nixpkgs.nixlore.dev>
References: <451618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451618#issuecomment-3593366522
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That warning just means it needs to be configured, not that it needs to be `true`. You need to set it to `false` for your GPU.
