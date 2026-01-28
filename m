From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] groff: 1.23.0 -> 1.24.1
Date: Wed, 28 Jan 2026 08:44:49 +0000
Message-ID: <481765.c3809852525@nixpkgs.nixlore.dev>
In-Reply-To: <481765@nixpkgs.nixlore.dev>
References: <481765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481765#issuecomment-3809852525
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More info on `--enable-year2038` can be found in the [gnulib module documentation](https://www.gnu.org/software//gnulib/manual/html_node/Avoiding-the-year-2038-problem.html). After going over it, it seems that the option is only relevant on 32-bit systems.
