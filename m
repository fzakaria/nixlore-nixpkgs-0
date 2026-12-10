From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/syncthing: module overwrites settings
Date: Thu, 10 Dec 2026 18:37:40 +0000
Message-ID: <428808.c7596489357@nixpkgs.nixlore.dev>
In-Reply-To: <428808@nixpkgs.nixlore.dev>
References: <428808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428808#issuecomment-7596489357
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [...] perhaps it should be an option (a la users.mutableUsers).

Yes, I think the default should be fully declarative (overwrite imperative configuration done in the web UI), but with the option to allow mixing styles.
