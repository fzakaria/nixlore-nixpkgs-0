From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: do not handle build exceptions in re-exec
Date: Thu, 09 Oct 2025 17:57:52 +0000
Message-ID: <450376.c3386955190@nixpkgs.nixlore.dev>
In-Reply-To: <450376@nixpkgs.nixlore.dev>
References: <450376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450376#issuecomment-3386955190
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM!

This probably needs to go to staging though, as it seems that this will rebuild all nixos tests.
