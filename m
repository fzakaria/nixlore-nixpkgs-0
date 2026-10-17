From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nsd: security issues < 4.15.1
Date: Sat, 17 Oct 2026 12:14:20 +0000
Message-ID: <574286.c6233755736@nixpkgs.nixlore.dev>
In-Reply-To: <574286@nixpkgs.nixlore.dev>
References: <574286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574286#issuecomment-6233755736
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream does not provide fixes for 4.12.0, if we want to address these in 25.11 and 26.05, we’d have to take the full update to 4.15, which brings compatibility problems. I’m not sure what the best way forward is then.
