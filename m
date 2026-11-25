From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mopidy: 3.4.2 -> 4.0.5
Date: Wed, 25 Nov 2026 20:50:55 +0000
Message-ID: <543550.c7174269833@nixpkgs.nixlore.dev>
In-Reply-To: <543550@nixpkgs.nixlore.dev>
References: <543550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543550#issuecomment-7174269833
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

YouTube now uses the official 4.0.4 tag and no longer needs `setuptools` at runtime. Muse and Subidy use `pkg-resources-backport`.
