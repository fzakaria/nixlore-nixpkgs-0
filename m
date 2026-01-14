From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.setuptools-rust: adjust setupHook inclusion condition
Date: Wed, 14 Jan 2026 11:14:33 +0000
Message-ID: <480005.c3749057316@nixpkgs.nixlore.dev>
In-Reply-To: <480005@nixpkgs.nixlore.dev>
References: <480005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480005#issuecomment-3749057316
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW I'm surprised there are no rebuilds triggered. There are many packages that use `setupttols-rust` in their `build-system`...
