From: "chrjabs" <chrjabs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-sat: 1.8.dev30 -> 1.9.dev2
Date: Tue, 14 Apr 2026 14:04:27 +0000
Message-ID: <503454.c4244503006@nixpkgs.nixlore.dev>
In-Reply-To: <503454@nixpkgs.nixlore.dev>
References: <503454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503454#issuecomment-4244503006
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `portmod` failures are interesting. I had seen a failure of `aarch64-linux` before when running the build in qemu, but `x86_64-linux` consistently seems to work for me. Not sure why they are failing for the bot @SuperSandro2000
