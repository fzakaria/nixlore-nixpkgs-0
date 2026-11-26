From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aurelia: init at 0.5.7
Date: Thu, 26 Nov 2026 03:10:10 +0000
Message-ID: <593374.c7181457305@nixpkgs.nixlore.dev>
In-Reply-To: <593374@nixpkgs.nixlore.dev>
References: <593374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593374#issuecomment-7181457305
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built and tested basic functionality on x86_64-linux, aarch64-linux and aarch64-darwin.

Everything seems good on linux, but darwin is a work in progress upstream so it still needs backporting commits, so I'd just wait for a release with proper support to enable darwin.

Thank you for this!
