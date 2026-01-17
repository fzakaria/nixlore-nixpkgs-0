From: "pho3nixf1re" <pho3nixf1re@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xone: 0.5.0 Fail to load firmware xone_dongle_02e6.bin
Date: Sat, 17 Jan 2026 19:17:04 +0000
Message-ID: <471331.c3764225784@nixpkgs.nixlore.dev>
In-Reply-To: <471331@nixpkgs.nixlore.dev>
References: <471331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471331#issuecomment-3764225784
X-GitHub-Login: pho3nixf1re
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I'm still getting that weird `$'\r': command not found` with your overlay. My understanding is that this bug was closed but the PR that applies the fix is not yet merged in https://github.com/NixOS/nixpkgs/pull/472163 .
