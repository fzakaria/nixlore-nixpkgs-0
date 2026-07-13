From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blueutil 2.13.0: failed to build on macOS Tahoe 26.5.2
Date: Mon, 13 Jul 2026 23:04:14 +0000
Message-ID: <540303.c4963643666@nixpkgs.nixlore.dev>
In-Reply-To: <540303@nixpkgs.nixlore.dev>
References: <540303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540303#issuecomment-4963643666
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

same issue seen in lots of darwin packages that is kind of being tracked in #536365, i've made a pull request to fix the package while we wait for that pr to be merged: #541621
