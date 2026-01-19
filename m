From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `dotnetCorePackages.sdk_9_0-source` since Y2026 #479348
Date: Mon, 19 Jan 2026 17:53:12 +0000
Message-ID: <481603.c3769549128@nixpkgs.nixlore.dev>
In-Reply-To: <481603@nixpkgs.nixlore.dev>
References: <481603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481603#issuecomment-3769549128
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bootstrapping build of `9.0.111` is an FOD that download binary dist from MSFT who built them in 2025, so it doesn't have to be build or get updated, right?
