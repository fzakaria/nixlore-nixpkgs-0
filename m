From: "typedrat" <typedrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent-exporter: init at 1.12.1
Date: Mon, 06 Oct 2025 22:54:11 +0000
Message-ID: <440033.c3374558864@nixpkgs.nixlore.dev>
In-Reply-To: <440033@nixpkgs.nixlore.dev>
References: <440033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440033#issuecomment-3374558864
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Good effort! There's some more moving parts involved into adding a prometheus exporter. Maybe it's easier if we get the package ready first. After that I can open a PR for the module and we can combine our efforts again, just like we're doing now for the package?

Okay, I've reverted this back to just the package. The module is in [`typedrat/nixpkgs/add-qbittorrent-exporter-module`](https://github.com/typedrat/nixpkgs/tree/add-qbittorrent-exporter-module).
