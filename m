From: "shazow" <shazow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wifitui : init at 0.7.1
Date: Sun, 02 Nov 2025 22:37:45 +0000
Message-ID: <452665.c3478443234@nixpkgs.nixlore.dev>
In-Reply-To: <452665@nixpkgs.nixlore.dev>
References: <452665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452665#issuecomment-3478443234
X-GitHub-Login: shazow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@greedoftheendless Take another read through these two documents for what the commits need to look like:
- https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions and 
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions

For practical examples, look through some of the recent merged init PRs: https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+init+is%3Amerged+

To keep this massive and very active repo easily auditable and maintainable, it requires a very specific format. :)
