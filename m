From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch-unwrapped: migrate from fastfetch.minimal
Date: Sun, 09 Aug 2026 22:09:20 +0000
Message-ID: <531869.c5234096443@nixpkgs.nixlore.dev>
In-Reply-To: <531869@nixpkgs.nixlore.dev>
References: <531869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531869#issuecomment-5234096443
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a difference between build and runtime closure. This was focused on optimizing runtime closure without sacrificing build functionality.
