From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreutils: patch `tail` printing too few lines
Date: Mon, 03 Nov 2025 08:03:23 +0000
Message-ID: <457547.c3479327807@nixpkgs.nixlore.dev>
In-Reply-To: <457547@nixpkgs.nixlore.dev>
References: <457547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457547#issuecomment-3479327807
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would lose us something like 24h of Hydra work at this point and probably even more for darwin.

Is there a reference showing that it's so bad that delaying the fix by two weeks would be a problem?
