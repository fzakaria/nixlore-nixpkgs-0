From: "jon-garmilla-dev" <jon-garmilla-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigbee2mqtt: 2.14.3 -> 2.14.4
Date: Thu, 03 Dec 2026 08:39:13 +0000
Message-ID: <596482.c7372558253@nixpkgs.nixlore.dev>
In-Reply-To: <596482@nixpkgs.nixlore.dev>
References: <596482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596482#issuecomment-7372558253
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right. I used AI to figure out how to test it and thought it was a good idea, I just didn't notice the passthru test or `--test`. I'll make sure to use `nix-update --build --test --commit` next time.
