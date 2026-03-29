From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mfcj4540dw driver
Date: Sun, 29 Mar 2026 21:21:52 +0000
Message-ID: <483119.c4151116842@nixpkgs.nixlore.dev>
In-Reply-To: <483119@nixpkgs.nixlore.dev>
References: <483119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483119#issuecomment-4151116842
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Printer drivers are such a mess, so if you can use it with IPP everywhere, then I suggest going that route instead.

That being said, as far long as you are here, if it works we can merge it as is. Reviewing manual patching of printer driver garbage is very annoying.
