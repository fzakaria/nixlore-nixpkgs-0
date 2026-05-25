From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vuetorrent: 2.33.0 -> 2.34.0
Date: Mon, 25 May 2026 09:26:06 +0000
Message-ID: <521905.c4533147998@nixpkgs.nixlore.dev>
In-Reply-To: <521905@nixpkgs.nixlore.dev>
References: <521905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521905#issuecomment-4533147998
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's caused by a bug in qbittorrent, unrelated to this package update:
- https://github.com/qbittorrent/qBittorrent/pull/24286
- https://github.com/qbittorrent/qBittorrent/issues/24038
