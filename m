From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.python-roborock: Incompatible with home-assistant 2026.2.x, requires 2026.3.x
Date: Mon, 16 Mar 2026 15:47:40 +0000
Message-ID: <500395.c4068662322@nixpkgs.nixlore.dev>
In-Reply-To: <500395@nixpkgs.nixlore.dev>
References: <500395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500395#issuecomment-4068662322
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`home-assistant.tests.components.roborock` builds successfully. I suggest you add a test upstream that would help us detect this in the future.
