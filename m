From: "agarmu" <agarmu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-vpn: fix build on macOS
Date: Tue, 11 Aug 2026 23:18:20 +0000
Message-ID: <551362.c5259968690@nixpkgs.nixlore.dev>
In-Reply-To: <551362@nixpkgs.nixlore.dev>
References: <551362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551362#issuecomment-5259968690
X-GitHub-Login: agarmu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this more and it seems more broken than I originally thought; mullvad-vpn launches but it doesn't actually connect.
