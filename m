From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: turbo-unwrapped
Date: Wed, 25 Feb 2026 13:13:30 +0000
Message-ID: <494026.c3959178291@nixpkgs.nixlore.dev>
In-Reply-To: <494026@nixpkgs.nixlore.dev>
References: <494026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494026#issuecomment-3959178291
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure is probably caused by the rust `1.93.0` update. Pr #485074 is going to fix this.
