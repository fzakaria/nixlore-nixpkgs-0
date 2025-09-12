From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: davinci-resolve (failure to build tbb)
Date: Fri, 12 Sep 2025 17:11:06 +0000
Message-ID: <442409.c3286157165@nixpkgs.nixlore.dev>
In-Reply-To: <442409@nixpkgs.nixlore.dev>
References: <442409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442409#issuecomment-3286157165
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only applied the patch to tbb_2021 and tbb_2022, not 2020 because that one didn't cross compile.
I can build `/nix/store/4xhziip9kpgmqchf9ykap8dd85kf58s2-tbb-2020.3.3.drv` for x86_64-linux on my machine.
The full log would be useful
