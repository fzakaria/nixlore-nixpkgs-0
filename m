From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weather: Move wrapPython from nativeBuildInputs to buildInputs
Date: Fri, 16 Jan 2026 09:14:03 +0000
Message-ID: <480617.c3758901779@nixpkgs.nixlore.dev>
In-Reply-To: <480617@nixpkgs.nixlore.dev>
References: <480617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480617#issuecomment-3758901779
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIKS, there is no consensus yet in #480392 whether the bug is actually in the packages and not in `python3.pkgs.wrapPython` implementation, so I am not sure whether it is right to merge it yet
