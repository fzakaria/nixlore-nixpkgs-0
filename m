From: "irgolic" <irgolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet: use brotli from nixpkgs instead of vendored copy
Date: Mon, 26 Oct 2026 15:27:47 +0000
Message-ID: <579247.c6419935253@nixpkgs.nixlore.dev>
In-Reply-To: <579247@nixpkgs.nixlore.dev>
References: <579247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579247#issuecomment-6419935253
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I only built and tested it on Linux for the presence of a vendored brotli decoder: https://gist.github.com/irgolic/1a4d2c41462be01a97a9765316bafb34. I did not run nixpkgs-review. 

I can rebase on top of yours once it's ready, if you prefer?
