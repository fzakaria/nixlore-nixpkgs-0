From: "Hedwig7s" <Hedwig7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distrobox: 1.8.2.5 -> 1.8.2.6
Date: Tue, 08 Dec 2026 18:03:05 +0000
Message-ID: <595737.c7526187933@nixpkgs.nixlore.dev>
In-Reply-To: <595737@nixpkgs.nixlore.dev>
References: <595737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595737#issuecomment-7526187933
X-GitHub-Login: Hedwig7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This release fixes a regression that broke `distrobox create` (the rslave option being formatted wrong with ro) , I'd recommend finding a way to ship it or a seperate temporary fix
