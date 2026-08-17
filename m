From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mattermost-desktop: 6.2.2 -> 6.3.0
Date: Mon, 17 Aug 2026 16:44:17 +0000
Message-ID: <552245.c5317832159@nixpkgs.nixlore.dev>
In-Reply-To: <552245@nixpkgs.nixlore.dev>
References: <552245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552245#issuecomment-5317832159
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mattermost-desktop [seems to have introduced](https://github.com/mattermost/desktop/pull/3896) a native module recently. I failed to notice this, probably because of nix-ld 🤦🏻. Proposed fix in #553674.
