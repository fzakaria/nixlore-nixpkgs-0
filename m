From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xkeyboard-config: option `fkeys:basic_13-24` does not work
Date: Tue, 26 Aug 2025 21:57:51 +0000
Message-ID: <436730.c3225852209@nixpkgs.nixlore.dev>
In-Reply-To: <436730@nixpkgs.nixlore.dev>
References: <436730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436730#issuecomment-3225852209
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you need to run `ydotool key 183:1 183:0` to press an release the key
releasing the key over and over again does nothing
