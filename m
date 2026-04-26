From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] daktari: init at 0.0.319
Date: Sun, 26 Apr 2026 16:51:31 +0000
Message-ID: <503764.c4322521542@nixpkgs.nixlore.dev>
In-Reply-To: <503764@nixpkgs.nixlore.dev>
References: <503764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503764#issuecomment-4322521542
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've drafted #513734 to "fix" the build on `darwin`. If we'd merge it first, we could remove the logic that makes `pyclip` optional.
