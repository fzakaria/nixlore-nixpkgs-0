From: "GnomedDev" <GnomedDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: androidenv: Contains x86_64-linux binaries on aarch64-linux
Date: Sun, 03 Aug 2025 16:09:45 +0000
Message-ID: <430486.c3148522813@nixpkgs.nixlore.dev>
In-Reply-To: <430486@nixpkgs.nixlore.dev>
References: <430486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430486#issuecomment-3148522813
X-GitHub-Login: GnomedDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm working on this now, and there looks to be instructions to build the SDK without compiling a device image. `repo sync` can also only download certain projects, so I'll find the minimal subset and report back how big that is.
