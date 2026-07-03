From: "crertel" <crertel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grok-build: init @ 0.2.82
Date: Fri, 03 Jul 2026 18:38:19 +0000
Message-ID: <538004.c4878666020@nixpkgs.nixlore.dev>
In-Reply-To: <538004@nixpkgs.nixlore.dev>
References: <538004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538004#issuecomment-4878666020
X-GitHub-Login: crertel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@numinit it should be happier now! One thing I'm not sure of--does the `installCheckPhase` stuff replace `nativeInstallCheckInputs`?

I'm operating on the assumption they'll *both* run.
