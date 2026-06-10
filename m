From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/polkit: modernize, make pkexec wrapper opt-in
Date: Wed, 10 Jun 2026 13:48:48 +0000
Message-ID: <530106.c4670932939@nixpkgs.nixlore.dev>
In-Reply-To: <530106@nixpkgs.nixlore.dev>
References: <530106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530106#issuecomment-4670932939
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be a dumb idea, but wouldn't a pkexec -> run0 alias option make sense for compatibility?
