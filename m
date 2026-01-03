From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.pygame: rename to pygame-original, point to pygame-ce for Python >= 3.14
Date: Sat, 03 Jan 2026 10:53:47 +0000
Message-ID: <475917.c3706971980@nixpkgs.nixlore.dev>
In-Reply-To: <475917@nixpkgs.nixlore.dev>
References: <475917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475917#issuecomment-3706971980
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keeping the `pygame->pygame-ce` migrations that require additional patching however is a good idea, as it makes it explicit why the patch is needed
