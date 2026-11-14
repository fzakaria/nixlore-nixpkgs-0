From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teleport: fix rdpclient linking with Go 1.26.11
Date: Sat, 14 Nov 2026 21:15:35 +0000
Message-ID: <588350.c6884312758@nixpkgs.nixlore.dev>
In-Reply-To: <588350@nixpkgs.nixlore.dev>
References: <588350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588350#issuecomment-6884312758
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice, thank you for helping out again! I got the first part, but the LTO bitcode was still a mystery for me.
I am starting a nixpkgs-gha-review, so we will see if that at least builds on darwin.
