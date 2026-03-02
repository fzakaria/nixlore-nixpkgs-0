From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readest: 0.9.100 -> 0.9.101
Date: Mon, 02 Mar 2026 22:17:38 +0000
Message-ID: <495897.c3987245146@nixpkgs.nixlore.dev>
In-Reply-To: <495897@nixpkgs.nixlore.dev>
References: <495897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495897#issuecomment-3987245146
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The program is segfaulting when I open any book ...

**Edit:** found the culprit, this happens when `Open Book in New Window` is disabled.
