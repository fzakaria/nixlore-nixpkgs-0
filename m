From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: writers.{writePyPy3,writePyPy3Bin,writePython3,writePython3Bin}: Support type checking
Date: Fri, 05 Dec 2025 21:24:02 +0000
Message-ID: <468086.c3618649311@nixpkgs.nixlore.dev>
In-Reply-To: <468086@nixpkgs.nixlore.dev>
References: <468086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468086#issuecomment-3618649311
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not add support for it through a PR? You could add a control variable to choose a different check tool, then add the implementation into the check script.
