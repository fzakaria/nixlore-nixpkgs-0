From: "Mars-Wave" <Mars-Wave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wdisplays: 1.1.3 -> 1.3.0
Date: Tue, 29 Sep 2026 20:39:45 +0000
Message-ID: <567876.c5898412284@nixpkgs.nixlore.dev>
In-Reply-To: <567876@nixpkgs.nixlore.dev>
References: <567876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567876#issuecomment-5898412284
X-GitHub-Login: Mars-Wave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 could you please label this like `backport release-26.05`? This 1.3.0 is a minor release with no breaking changes. There are no new dependencies. Saving to the kanshi config is off unless switched on in the menu. The release fixes some crashes too: around the screen name overlays, on close, and when unplugging monitors.
