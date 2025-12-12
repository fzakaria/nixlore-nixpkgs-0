From: "make-42" <make-42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware: amdgpu regression causing freezes, fix available upstream
Date: Fri, 12 Dec 2025 19:08:28 +0000
Message-ID: <466945.c3647785270@nixpkgs.nixlore.dev>
In-Reply-To: <466945@nixpkgs.nixlore.dev>
References: <466945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466945#issuecomment-3647785270
X-GitHub-Login: make-42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also experiencing this.

I'd been racking my brain as to why my system would freeze as soon as I moved my mouse on GDM (on boot), I did everything from changing login managers, trying to run Niri through the tty to no avail. This seems to be the issue I'm facing.

System is with an RX 9070 XT.
