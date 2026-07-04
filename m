From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroclaw: 0.8.0 -> 0.8.2
Date: Sat, 04 Jul 2026 20:59:47 +0000
Message-ID: <538435.c4883789772@nixpkgs.nixlore.dev>
In-Reply-To: <538435@nixpkgs.nixlore.dev>
References: <538435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538435#issuecomment-4883789772
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what to make of the aarch64-linux failure and I don't have easy access to a box to test on it.

```
         > error: linker `aarch64-linux-gnu-gcc` not found
         >   |
         >   = note: No such file or directory (os error 2)
         >
         > error: could not compile `quote` (build script) due to 1 previous error
```
