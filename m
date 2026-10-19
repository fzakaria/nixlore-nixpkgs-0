From: "yueyinqiu" <yueyinqiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: 3.2.32 -> 3.2.34
Date: Mon, 19 Oct 2026 13:37:22 +0000
Message-ID: <564893.c6268558104@nixpkgs.nixlore.dev>
In-Reply-To: <564893@nixpkgs.nixlore.dev>
References: <564893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564893#issuecomment-6268558104
X-GitHub-Login: yueyinqiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm... Sorry but I seem to have forgotten about `proxyImpureEnvVars`. Perhaps this deserves a immediate fix? I'll also try converting `sources.nix` to json. And... should `runCommandLocal` be replaced?
