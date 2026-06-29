From: "darkone-linux" <darkone-linux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ais-catcher: init at 0.70
Date: Mon, 29 Jun 2026 01:27:02 +0000
Message-ID: <535848.c4828207104@nixpkgs.nixlore.dev>
In-Reply-To: <535848@nixpkgs.nixlore.dev>
References: <535848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535848#issuecomment-4828207104
X-GitHub-Login: darkone-linux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Disclosure: the packaging was drafted with AI assistance and reviewed,
> > built and tested by the maintainer, who takes responsibility for the change.
> 
> Thank you for your responsible disclosure and overall very high-quality PR. Would you mind disclosing what model/harness you used?

I used Claude Opus (via Claude Code) as a quality-control pass on this packaging. The package itself comes from [my pypilot-nix project](https://github.com/darkone-linux/pypilot-nix/blob/main/pkgs/ais-catcher.nix), and I used the model to clean and check the nixpkgs conventions before submitting it to the main project.
