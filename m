From: "fail600time" <fail600time@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flacon 12.0.0 does not include sox utility
Date: Tue, 15 Sep 2026 09:01:11 +0000
Message-ID: <555522.c5677538795@nixpkgs.nixlore.dev>
In-Reply-To: <555522@nixpkgs.nixlore.dev>
References: <555522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555522#issuecomment-5677538795
X-GitHub-Login: fail600time
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently sox utilities and all the dependecy is already installed, but for some reason the hash on the program path is wrong. Manually can be fixed by changing program path to correct directory
