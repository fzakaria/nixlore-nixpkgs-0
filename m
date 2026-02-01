From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mpv
Date: Sun, 01 Feb 2026 10:15:54 +0000
Message-ID: <485876.c3830815606@nixpkgs.nixlore.dev>
In-Reply-To: <485876@nixpkgs.nixlore.dev>
References: <485876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485876#issuecomment-3830815606
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try `master`? Swift on darwin [builds again on Hydra](https://hydra.nixos.org/job/nixpkgs/unstable/swift.aarch64-darwin/all) after #485174 got merged. See also #483584.

Accessing the logs requires authentication btw.
