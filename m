From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: start vconsole-setup service after local-fs.target
Date: Wed, 06 Aug 2025 12:37:26 +0000
Message-ID: <430883.c3159994452@nixpkgs.nixlore.dev>
In-Reply-To: <430883@nixpkgs.nixlore.dev>
References: <430883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430883#issuecomment-3159994452
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The thing is it is very hard to pinpoint what exactly is causing it. I might try removing console config then see if this issue persists, once I get home today.

Pinging @PopeRigby @waffle8946 @fzakaria from the Discourse thread, would love to get a reproducible example config to know what exactly causing this.
