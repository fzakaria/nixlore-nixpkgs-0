From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/resolvconf: check if posix acl is supported or fallback
Date: Thu, 19 Nov 2026 03:13:46 +0000
Message-ID: <586540.c6998554806@nixpkgs.nixlore.dev>
In-Reply-To: <586540@nixpkgs.nixlore.dev>
References: <586540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586540#issuecomment-6998554806
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but i don't know where/how

Not extremely familiar with container tests myself, but there are a number located as `nixos/tests/containers-<testname>.nix`. I would assume that is a reasonable place to add this.
