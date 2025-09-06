From: "jakobkukla" <jakobkukla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhd: 4.8.0.0 -> 4.9.0.0
Date: Sat, 06 Sep 2025 16:12:50 +0000
Message-ID: <440695.c3262518832@nixpkgs.nixlore.dev>
In-Reply-To: <440695@nixpkgs.nixlore.dev>
References: <440695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440695#issuecomment-3262518832
X-GitHub-Login: jakobkukla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because of this [upstream commit](https://github.com/EttusResearch/uhd/commit/6a4a1650aaec9601bda7684c65d3045f8e8caf0e#diff-1f3bf4222ca2228fe52e6ec8c68fa99e8af7828a0d218ea72480ccff20846bf8) the build fails as it's running into #144170 now. Will convert this to draft for the time being and fix it.
