From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] oterm: 0.14.7 -> 0.26.0 + shell completions
Date: Tue, 03 Nov 2026 10:32:35 +0000
Message-ID: <567684.c6601256643@nixpkgs.nixlore.dev>
In-Reply-To: <567684@nixpkgs.nixlore.dev>
References: <567684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567684#issuecomment-6601256643
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Should I add `broken = lib.versionAtLeast mcp.version "2";` to `mistralai` ?
- oterm does build, not sure why your nixpkgs-review tripped over it
