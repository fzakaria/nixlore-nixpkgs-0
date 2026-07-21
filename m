From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] alttab: 1.7.1 -> 1.8.0; xdotool: enable on darwin
Date: Tue, 21 Jul 2026 02:25:47 +0000
Message-ID: <511271.c5029508244@nixpkgs.nixlore.dev>
In-Reply-To: <511271@nixpkgs.nixlore.dev>
References: <511271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511271#issuecomment-5029508244
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest push only marks `dragonfly` as linux only (it was "unlocked" by enabling xdotool on darwin, but it's broken and requires more python dependencies packaged to work on darwin).
