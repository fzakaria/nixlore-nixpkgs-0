From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-extensions.elijah-potter.harper: pin architecture to linux-x64
Date: Mon, 15 Jun 2026 21:33:38 +0000
Message-ID: <496604.c4712633547@nixpkgs.nixlore.dev>
In-Reply-To: <496604@nixpkgs.nixlore.dev>
References: <496604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496604#issuecomment-4712633547
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what i'm proposing is to hardcode e.g. `arch = "linux-x64"`, netting us a single hash to care about (with a comment about the situation), and fix the difference in postInstall

>  Sorry for the wait, I had a pretty full weekend.

I encourage you to enjoy your time, nixpkgs can wait :)
