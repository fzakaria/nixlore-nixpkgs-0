From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.libplasma: fix build nondeterminism
Date: Mon, 15 Dec 2025 14:13:38 +0000
Message-ID: <470994.c3655861331@nixpkgs.nixlore.dev>
In-Reply-To: <470994@nixpkgs.nixlore.dev>
References: <470994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470994#issuecomment-3655861331
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested in a vm (once I figured out I had to pass `-vga qxl` to qemu to make wayland work :laughing: ), plasma starts fine.
