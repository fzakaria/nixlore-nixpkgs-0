From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-cts: 1.4.3.1 -> 1.4.3.2
Date: Mon, 28 Jul 2025 11:29:38 +0000
Message-ID: <428982.c3126792763@nixpkgs.nixlore.dev>
In-Reply-To: <428982@nixpkgs.nixlore.dev>
References: <428982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428982#issuecomment-3126792763
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/nixpkgs-merge-bot merge

Builds for me as well. Test doesn’t pass anymore, though it also doesn’t pass before this update, so a regression somewhere else. deqp-vk works with my installed vulkan driver.
