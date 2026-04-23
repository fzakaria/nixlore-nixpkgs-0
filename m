From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 9.0.1 -> 9.1.0
Date: Thu, 23 Apr 2026 20:30:04 +0000
Message-ID: <512177.c4307778195@nixpkgs.nixlore.dev>
In-Reply-To: <512177@nixpkgs.nixlore.dev>
References: <512177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512177#issuecomment-4307778195
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no helper script for those FOD hashes, so same flow as with any other - try to build it somewhere and fix the value.
Here's what I get for new values https://github.com/boltzmannrain/nixpkgs/commit/44dfd1c3c3828b76805d9914032807579b21a242
