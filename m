From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timidity: fix build with gcc15
Date: Tue, 16 Dec 2025 07:12:58 +0000
Message-ID: <470974.c3659144384@nixpkgs.nixlore.dev>
In-Reply-To: <470974@nixpkgs.nixlore.dev>
References: <470974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470974#issuecomment-3659144384
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It only affects staging (where gcc15 default is), `timidity` on master seems to build fine.
I can change it back, if it will be better to go through master first.
