From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 7.1.2-4 -> 7.1.2-5
Date: Mon, 06 Oct 2025 23:30:54 +0000
Message-ID: <449279.c3374635733@nixpkgs.nixlore.dev>
In-Reply-To: <449279@nixpkgs.nixlore.dev>
References: <449279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449279#issuecomment-3374635733
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because this change has 500+ rebuilds, normally I'd target staging branch, but since https://github.com/NixOS/nixpkgs/pull/449167 is on master, I think this should probably go to master too (pending investigation into test failures)
