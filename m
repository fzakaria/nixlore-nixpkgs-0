From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] firefox_decrypt: 1.1.1 -> 1.1.3
Date: Mon, 23 Feb 2026 13:24:46 +0000
Message-ID: <493279.c3944775362@nixpkgs.nixlore.dev>
In-Reply-To: <493279@nixpkgs.nixlore.dev>
References: <493279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493279#issuecomment-3944775362
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to 1.1.3, tests are now run in `checkPhase`.

@unode What is the reason you created your own test runner and do not use plain `unittest`?
