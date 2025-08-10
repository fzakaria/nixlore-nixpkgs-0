From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos: allow more things to be disabled
Date: Sun, 10 Aug 2025 20:37:19 +0000
Message-ID: <429695.c3172877348@nixpkgs.nixlore.dev>
In-Reply-To: <429695@nixpkgs.nixlore.dev>
References: <429695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429695#issuecomment-3172877348
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for catching this.

Note that this would've been caught by Hydra as well and would not have ended up in any channels.  I do recommend using unstable and not master directly unless you're intending to catch bugs early (in that case; thanks!)
