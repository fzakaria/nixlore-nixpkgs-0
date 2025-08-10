From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] LycheeSlicer: fix mainProgram, wayland and extraPkgs, add maintainer ZachDavies
Date: Sun, 10 Aug 2025 11:04:46 +0000
Message-ID: <432482.c3172549441@nixpkgs.nixlore.dev>
In-Reply-To: <432482@nixpkgs.nixlore.dev>
References: <432482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432482#issuecomment-3172549441
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, it's not a new package, it's an update; apologies for misinformation. In this case the correct number of commits should be 4:
- `maintainers: add ZachDavies`
- `LycheeSlicer: add ZachDavies to maintainers`
- `LycheeSlicer: fix program naming` (where you only edit the desktop item and `meta.mainProgram`)
- `LycheeSlicer: add Wayland libraries to the wrapper`
