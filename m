From: "lierdakil" <lierdakil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/anubis: default values for BIND and METRICS_BIND fail the module's own assertions
Date: Sat, 13 Dec 2025 13:27:21 +0000
Message-ID: <464783.c3649413853@nixpkgs.nixlore.dev>
In-Reply-To: <464783@nixpkgs.nixlore.dev>
References: <464783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464783#issuecomment-3649413853
X-GitHub-Login: lierdakil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, the error message is entirely unhelpful. I.e. I don't care about metrics, the same as OP, and I also rely on the default `BIND` value. And the error message does not give me any actionable items, as I'm not setting either `BIND` or `METRICS_BIND`.

Honestly, I'm 10 minutes in and still not sure what it wants with me. Frankly, this is arguably handled extremely poorly.
