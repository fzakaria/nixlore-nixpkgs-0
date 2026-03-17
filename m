From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaynotificationcenter: 0.12.3 -> 0.12.5
Date: Tue, 17 Mar 2026 12:21:52 +0000
Message-ID: <485461.r3960350449@nixpkgs.nixlore.dev>
In-Reply-To: <485461@nixpkgs.nixlore.dev>
References: <485461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485461#pullrequestreview-3960350449
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I don't see new dependencies. There is a new dbus service, but the current buildInputs is probably handling it automatically.

Reviewed-by: PedroHLC <PedroHLC@users.noreply.github.com>
