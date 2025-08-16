From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duckstation-unofficial: init at 0.1-9483
Date: Sat, 16 Aug 2025 01:25:44 +0000
Message-ID: <433242.c3193112596@nixpkgs.nixlore.dev>
In-Reply-To: <433242@nixpkgs.nixlore.dev>
References: <433242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433242#issuecomment-3193112596
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a new previous commit that enables building shared libraries for the `spirv-cross` package, this removes the package override needed within duckstation-unofficial.
