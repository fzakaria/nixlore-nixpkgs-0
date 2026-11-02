From: "jeltsch" <jeltsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freeciv21: init at 3.2-dev.4
Date: Mon, 02 Nov 2026 21:26:52 +0000
Message-ID: <542738.c6588872101@nixpkgs.nixlore.dev>
In-Reply-To: <542738@nixpkgs.nixlore.dev>
References: <542738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542738#issuecomment-6588872101
X-GitHub-Login: jeltsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this info, @EpicEric. Could you maybe give me a hint regarding *why* building this package fails? I know that it is because `xgettext` cannot be found, but I don’t know *why* it cannot be found. I’m using this `freeciv21` package on my own system, which runs NixOS 26.05, and it works perfectly there. What has changed in Nixpkgs that it doesn’t work anymore in newer versions?
