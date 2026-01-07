From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/switchable-system: improve switch inhibitors
Date: Wed, 07 Jan 2026 17:02:36 +0000
Message-ID: <477800.c3719843784@nixpkgs.nixlore.dev>
In-Reply-To: <477800@nixpkgs.nixlore.dev>
References: <477800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477800#issuecomment-3719843784
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going to nitpick the message:

- JSON output bad, we can do something like `foo: 23 -> 24` the same way we do in commit messages
- "switch inhibitors" is a big word to drop on people, maybe say something like "critical packages that can't be replaced at runtime" or something
- active voice?
