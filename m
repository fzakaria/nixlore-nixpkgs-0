From: "Username404-59" <Username404-59@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprproxlock: 0.1.1 -> 0.1.2
Date: Fri, 28 Aug 2026 00:04:06 +0000
Message-ID: <557192.c5446672194@nixpkgs.nixlore.dev>
In-Reply-To: <557192@nixpkgs.nixlore.dev>
References: <557192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557192#issuecomment-5446672194
X-GitHub-Login: Username404-59
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, I missed that! The conventional way would be `skipTests = true;`, which I think I'd prefer.

Googled it and couldn't find anything, so I wrote `doCheck = false` instead 👍
