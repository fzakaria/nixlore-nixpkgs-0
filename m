From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_24: 24.11.0 -> 24.11.1
Date: Fri, 14 Nov 2025 08:18:59 +0000
Message-ID: <460791.c3531521416@nixpkgs.nixlore.dev>
In-Reply-To: <460791@nixpkgs.nixlore.dev>
References: <460791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460791#issuecomment-3531521416
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIUC that's clang failing to build, not nodejs_24. I wouldn't say it's expected, but it's not related to this PR, I don't see how it could be (and it seems to be fixed as of https://hydra.nixos.org/build/313309330)
