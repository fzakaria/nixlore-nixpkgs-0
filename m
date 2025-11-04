From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jdk23: EOL
Date: Tue, 04 Nov 2025 14:53:16 +0000
Message-ID: <446395.c3486388898@nixpkgs.nixlore.dev>
In-Reply-To: <446395@nixpkgs.nixlore.dev>
References: <446395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446395#issuecomment-3486388898
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW speaking of updating / removing old jdk versions. Are you aware that the default `jdk` attribute is pointing to `jdk21` and hence is broken?

@doronbehar May I ask what you mean by "broken"? `jdk21` builds on all 4 platforms we build on Hydra. Yes it needs an update, but is there more?
