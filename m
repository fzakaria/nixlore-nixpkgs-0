From: "chopper2000uk" <chopper2000uk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] silverbullet-desktop: init at 3.0.1
Date: Tue, 01 Dec 2026 10:48:33 +0000
Message-ID: <594075.c7308754722@nixpkgs.nixlore.dev>
In-Reply-To: <594075@nixpkgs.nixlore.dev>
References: <594075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594075#issuecomment-7308754722
X-GitHub-Login: chopper2000uk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `silverbullet-cli` package was dropped as it was previously bundled in the `silverbullet` builds (https://github.com/NixOS/nixpkgs/pull/580259). 
Not sure that is now the case since version 3 (https://docs.silverbullet.md/Integrations/CLI)?
If so it probably make sense to resurrect the `silverbullet-cli` package as well.
