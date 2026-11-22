From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keepassxc: "Failed to authenticate with Quick Unlock: Polkit authorisation failed"
Date: Sun, 22 Nov 2026 21:54:37 +0000
Message-ID: <591817.c7086406091@nixpkgs.nixlore.dev>
In-Reply-To: <591817@nixpkgs.nixlore.dev>
References: <591817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/591817#issuecomment-7086406091
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A workaround I used was installing the polkit policy system-wide while keeping the app installed per-user.
