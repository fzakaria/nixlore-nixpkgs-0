From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/go2rtc: harden systemd service
Date: Sun, 19 Jul 2026 13:43:36 +0000
Message-ID: <490641.r4730833554@nixpkgs.nixlore.dev>
In-Reply-To: <490641@nixpkgs.nixlore.dev>
References: <490641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490641#pullrequestreview-4730833554
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks and sorry for the long wait.

What prevents us from setting `MemoryDenyWriteExecute=true`?
