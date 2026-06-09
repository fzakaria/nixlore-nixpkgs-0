From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] misskey: 2025.12.2 -> 2026.5.4
Date: Tue, 09 Jun 2026 08:16:28 +0000
Message-ID: <529788.c4657710110@nixpkgs.nixlore.dev>
In-Reply-To: <529788@nixpkgs.nixlore.dev>
References: <529788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529788#issuecomment-4657710110
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

github actions aarch64 runner doesn't have kvm, so it is dead slow and thus the test timedout.
