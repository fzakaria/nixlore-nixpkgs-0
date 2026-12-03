From: "HugoMartel" <HugoMartel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ns-3: propagated pythonEnv prevents devShells custom Python envs from working properly
Date: Thu, 03 Dec 2026 14:12:27 +0000
Message-ID: <595801.c7381064266@nixpkgs.nixlore.dev>
In-Reply-To: <595801@nixpkgs.nixlore.dev>
References: <595801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/595801#issuecomment-7381064266
X-GitHub-Login: HugoMartel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll try to take a further look this weekend!

Are there other known quirks or improvements that you had in mind that I could possibly include in a PR?

e.g. updating to `ns-3` 49 (which fixes the warnings as errors issue that occurred some weeks ago), or cleaning up the documentation generation?
