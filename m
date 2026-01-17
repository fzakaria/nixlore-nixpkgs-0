From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rspamd: 3.13.0 -> 3.14.2
Date: Sat, 17 Jan 2026 19:32:20 +0000
Message-ID: <481032.c3764241952@nixpkgs.nixlore.dev>
In-Reply-To: <481032@nixpkgs.nixlore.dev>
References: <481032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481032#issuecomment-3764241952
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup. I was able to process that stuck email without rspamd segfaulting again.

Might be a good idea to backport this to stable as well (or another minor release fix), but I'll leave that decision up to the maintainers.
