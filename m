From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/music-assistant: Add squeezelite/slimproto firewall ports
Date: Sun, 14 Jun 2026 19:01:52 +0000
Message-ID: <521226.r4493413792@nixpkgs.nixlore.dev>
In-Reply-To: <521226@nixpkgs.nixlore.dev>
References: <521226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521226#pullrequestreview-4493413792
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can you please amend your commit to say `nixos/music-assistant:` instead of `music-assistant:`, since this the module[^1], not the package, please?

Looks good to me otherwise. Thanks!

[^1]: [nixos/README.md#commit-conventions](https://github.com/NixOS/nixpkgs/blob/94af5fb07bc318fb359ad100ab64457ccbbaf38a/nixos/README.md#commit-conventions)
