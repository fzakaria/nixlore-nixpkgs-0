From: "truh" <truh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] (Part 4) various: replace `systemd.services.<name>.{script,preStart}` with `ExecStart{,Pre}`
Date: Tue, 11 Aug 2026 12:23:06 +0000
Message-ID: <481640.c5253096298@nixpkgs.nixlore.dev>
In-Reply-To: <481640@nixpkgs.nixlore.dev>
References: <481640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481640#issuecomment-5253096298
X-GitHub-Login: truh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really can't review a PR modifying 17 different modules. Have you tested whether the modules work correctly with your changes?
