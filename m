From: "0xDracula" <0xDracula@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cloudflare-warp: warp-taskbar not working (cannot open display)
Date: Tue, 29 Jul 2025 22:56:11 +0000
Message-ID: <429481.c3134307303@nixpkgs.nixlore.dev>
In-Reply-To: <429481@nixpkgs.nixlore.dev>
References: <429481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429481#issuecomment-3134307303
X-GitHub-Login: 0xDracula
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also the issue is preventing me from logging out, to log out I should disable warp-taskbar manually
`systemctl --user stop warp-taskbar`
