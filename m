From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teleport: fix rdpclient linking with Go 1.26.11
Date: Sat, 14 Nov 2026 21:25:25 +0000
Message-ID: <588350.c6884431768@nixpkgs.nixlore.dev>
In-Reply-To: <588350@nixpkgs.nixlore.dev>
References: <588350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588350#issuecomment-6884431768
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As upstream sooner or later also will have this problem (currently they use 1.26.7), the patch will most likely fail to apply, so their adaptation then can most likely be used here as well. Let's see how they will handle that.
