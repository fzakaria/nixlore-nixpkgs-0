From: "elfenermarcell" <elfenermarcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Google Chrome: Stopped rendering CJK characters
Date: Sat, 22 Nov 2025 21:10:53 +0000
Message-ID: <463615.c3567052281@nixpkgs.nixlore.dev>
In-Reply-To: <463615@nixpkgs.nixlore.dev>
References: <463615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463615#issuecomment-3567052281
X-GitHub-Login: elfenermarcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could be the same weirdness as described in the comments of #396793

Does enabling `fonts.fontconfig.useEmbeddedBitmaps` fix it?
