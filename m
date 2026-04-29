From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tlsrpt: add organization name to sender address
Date: Wed, 29 Apr 2026 12:28:52 +0000
Message-ID: <513018.c4343649961@nixpkgs.nixlore.dev>
In-Reply-To: <513018@nixpkgs.nixlore.dev>
References: <513018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513018#issuecomment-4343649961
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current variant should work.

Configured it so that `sendmail` records the return path.
