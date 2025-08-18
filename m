From: "askielboe" <askielboe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftlint: 0.59.0 -> 0.59.1, add linux support
Date: Mon, 18 Aug 2025 08:35:33 +0000
Message-ID: <429346.c3195680245@nixpkgs.nixlore.dev>
In-Reply-To: <429346@nixpkgs.nixlore.dev>
References: <429346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429346#issuecomment-3195680245
X-GitHub-Login: askielboe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your helpful comments. I tried to get this running without warnings using the method you proposed, as well as some other workarounds, but I could not make the library warnings go away.

I went so far as to try and build from source, but have not been able to make this work either.

I have decided to drop this for now. Dynamically linked binaries are tricky to work with..
