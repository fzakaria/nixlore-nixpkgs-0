From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeBinaryWrapper: add --set-from-file option
Date: Fri, 09 Jan 2026 11:12:08 +0000
Message-ID: <478261.c3728471955@nixpkgs.nixlore.dev>
In-Reply-To: <478261@nixpkgs.nixlore.dev>
References: <478261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478261#issuecomment-3728471955
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something adjacent I'd find useful is to be able to source the equivalent of systemd's `EnvironmentFile` directive: https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#EnvironmentFile=.
Not a blocker for this feature addition though.
