From: "Lippiece" <Lippiece@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bottles: gamescope crashes itself and kwin
Date: Mon, 03 Aug 2026 23:06:29 +0000
Message-ID: <548816.c5172679520@nixpkgs.nixlore.dev>
In-Reply-To: <548816@nixpkgs.nixlore.dev>
References: <548816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548816#issuecomment-5172679520
X-GitHub-Login: Lippiece
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It happens when running any program with gamescope in Bottles. I'm not sure about Steam, I don't use it. Do you mean set up launch parameters as `gamescope %`? Note that I can run command from the log, which is `/nix/store/912w6gyj0l35vj4cmdzlnqi9iq58hfiy-gamescope-3.16.25/bin/gamescope -b -r 60.0 -o 5.0 -- /home/lippiece/.local/share/bottles/temp/tmpa4x49u65.sh` in this case.
