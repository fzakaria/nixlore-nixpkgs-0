From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lenovo-legion: use unstable update script; build with qt6
Date: Thu, 16 Oct 2025 12:11:52 +0000
Message-ID: <452491.c3410603723@nixpkgs.nixlore.dev>
In-Reply-To: <452491@nixpkgs.nixlore.dev>
References: <452491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452491#issuecomment-3410603723
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure why we're building for `aarch64-linux` anyway since they are all `x86_64-linux` anyway. Maybe we can mark it as just available on the correct architecture?

That's a good point. Done.
