From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] modrinth-app-unwrapped: 0.10.26 -> 0.10.27, adopt
Date: Tue, 27 Jan 2026 19:52:49 +0000
Message-ID: <484433.c3807216920@nixpkgs.nixlore.dev>
In-Reply-To: <484433@nixpkgs.nixlore.dev>
References: <484433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484433#issuecomment-3807216920
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce the CI failure locally, but I don't know what is causing it (maybe some cross-compilation issues). I don't think it is caused by this backport though, since it is also failing on `master` for me.
