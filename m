From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/autossh-ng: init: autossh without autossh
Date: Sun, 22 Feb 2026 10:44:00 +0000
Message-ID: <490769.c3940687543@nixpkgs.nixlore.dev>
In-Reply-To: <490769@nixpkgs.nixlore.dev>
References: <490769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490769#issuecomment-3940687543
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fair enough.

>  better first-use experience 

It's not just first-use experience.  I'm putting this on a computer that I'll only have access to every 6 months (I'm leaving it at my 90 year old grandmother's place).  If for some reason I have to rebuild the server and the client can't ssh into it due to host key mismatch, that's it for the setup for multiple months (there's no way grandma's opening vim and removing the old keys from known_hosts).
