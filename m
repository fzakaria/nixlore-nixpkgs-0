From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.46.1 -> 0.46.2
Date: Sun, 29 Mar 2026 19:16:03 +0000
Message-ID: <501885.c4150898083@nixpkgs.nixlore.dev>
In-Reply-To: <501885@nixpkgs.nixlore.dev>
References: <501885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501885#issuecomment-4150898083
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm it builds and runs on MacOS 26.2.

The `fish` failure that caused `aarch64-linux` break is unrelated and can be seen in Hydra: https://cache.nixos.org/log/221h3cfqkz3c5hyrgaz0c60ci0bhy4g3-fish-4.6.0.drv
