From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysilero-vad: 2.1.1 -> 3.0.1
Date: Thu, 11 Dec 2025 18:17:08 +0000
Message-ID: <469693.c3643201432@nixpkgs.nixlore.dev>
In-Reply-To: <469693@nixpkgs.nixlore.dev>
References: <469693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469693#issuecomment-3643201432
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Need to understand API compat.

[wyoming-satellite](https://github.com/rhasspy/wyoming-satellite/blob/v1.4.1/pyproject.toml#L34) pins 1.x and is the only relevant consumer, I think.
