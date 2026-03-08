From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdvlk,nixos/amdvlk: drop
Date: Sun, 08 Mar 2026 21:56:20 +0000
Message-ID: <444693.c4020095465@nixpkgs.nixlore.dev>
In-Reply-To: <444693@nixpkgs.nixlore.dev>
References: <444693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444693#issuecomment-4020095465
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`vulkaninfo` returns `Found no drivers!` for me.
Anyone else?

I have set `hardware.graphics.enable = true;`, shouldn't this suffice?
