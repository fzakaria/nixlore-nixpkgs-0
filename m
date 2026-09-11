From: "esteve" <esteve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mise: 2026.8.6 -> 2026.9.3
Date: Fri, 11 Sep 2026 09:33:21 +0000
Message-ID: <561305.c5632465106@nixpkgs.nixlore.dev>
In-Reply-To: <561305@nixpkgs.nixlore.dev>
References: <561305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561305#issuecomment-5632465106
X-GitHub-Login: esteve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@konradmalik another approach would be to see if upstream would be ok with an extra option that enables notifications if an adhoc signature is used (i.e. via rcodesign) when `identity = "-"`
