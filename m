From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parallel-launcher: 8.3.0 -> 9.0.2
Date: Sun, 16 Nov 2025 13:41:19 +0000
Message-ID: <452803.r3470201077@nixpkgs.nixlore.dev>
In-Reply-To: <452803@nixpkgs.nixlore.dev>
References: <452803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452803#pullrequestreview-3470201077
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds and runs fine on `x86_64-linux`.

IMO, the handling of discord-rpc in this PR is fine. Personally, I wouldn't reintroduce the automatic download unless the upstream changes to some maintained fork.

Reviewed-by: marcin-serwin <marcin-serwin@users.noreply.github.com>
