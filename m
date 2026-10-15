From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sphinx
Date: Thu, 15 Oct 2026 08:17:46 +0000
Message-ID: <572919.c6187676957@nixpkgs.nixlore.dev>
In-Reply-To: <572919@nixpkgs.nixlore.dev>
References: <572919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/572919#issuecomment-6187676957
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i was able to reliably reproduce with 2.34.* sandbox=on and arch=x86/arm-linux, however I switched to nix 2.35.3 in the meantime and locked to the latest staging. I can no longer reproduce the issue
