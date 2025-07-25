From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openldap (i686-pc-linux-gnu)
Date: Fri, 25 Jul 2025 17:01:40 +0000
Message-ID: <426717.c3119503373@nixpkgs.nixlore.dev>
In-Reply-To: <426717@nixpkgs.nixlore.dev>
References: <426717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426717#issuecomment-3119503373
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests are flaky sometimes, we might just want to kill them on i686-linux.
