From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stalwart: add module-specific `stateVersion`, clean up and switch logging from stdout to journal
Date: Fri, 20 Feb 2026 06:30:50 +0000
Message-ID: <489143.c3931949742@nixpkgs.nixlore.dev>
In-Reply-To: <489143@nixpkgs.nixlore.dev>
References: <489143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489143#issuecomment-3931949742
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to include an example like "the current NixOS version" in this error message.

https://github.com/NixOS/nixpkgs/blob/dfcc8a7bfb5b581331aeb110204076188636c7a2/lib/modules.nix#L1212
