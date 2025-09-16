From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot: 4.4.1-stable -> 4.5-stable
Date: Tue, 16 Sep 2025 16:45:49 +0000
Message-ID: <443435.c3299571174@nixpkgs.nixlore.dev>
In-Reply-To: <443435@nixpkgs.nixlore.dev>
References: <443435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443435#issuecomment-3299571174
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you have this problem too?

As the update script only seemed to be intended for patch updates, I just populated the hashes by building the package after doing all the boilerplate work by hand, and then ran fetchdeps manually to generate the deps.json.
