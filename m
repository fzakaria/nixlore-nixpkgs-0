From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rhythia: init at 0.2.0
Date: Sat, 12 Sep 2026 23:30:15 +0000
Message-ID: <562711.c5649402667@nixpkgs.nixlore.dev>
In-Reply-To: <562711@nixpkgs.nixlore.dev>
References: <562711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562711#issuecomment-5649402667
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just learned from a cool person on the discord that they removed the ffmpeg addon on the `indev branch, so I tested that and it still segfaults on `aarch64-linux` but there's no godot errors, meaning it's most likely in the same state as on `x86_64-linux`
