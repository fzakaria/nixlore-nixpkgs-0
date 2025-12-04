From: "juliadin" <juliadin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sdrpp: core dump during start
Date: Thu, 04 Dec 2025 10:57:44 +0000
Message-ID: <467610.c3611517109@nixpkgs.nixlore.dev>
In-Reply-To: <467610@nixpkgs.nixlore.dev>
References: <467610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467610#issuecomment-3611517109
X-GitHub-Login: juliadin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i tried starting it several times: same outcome.
i tried removing the config file: same outcome.
i tried creating the folders that were mentioned in the warnings: same outcome. 

I also tried all combinations of the above, the log is mostly the same, when the files containing the `@prefix@` path are created the corresponding warnings vanish, but no other differences.
