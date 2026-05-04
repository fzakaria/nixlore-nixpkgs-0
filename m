From: "yuifm" <yuifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_steam:_Proton_11_(Wine_11)_DX12_games_fail_=E2=80=94_"Direc?= =?utf-8?q?tX_12_is_not_supported"?=
Date: Mon, 04 May 2026 13:41:38 +0000
Message-ID: <515660.c4371530796@nixpkgs.nixlore.dev>
In-Reply-To: <515660@nixpkgs.nixlore.dev>
References: <515660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515660#issuecomment-4371530796
X-GitHub-Login: yuifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can reproduce with Windrose, except all of my compatibility tools are giving the error.


Tools tested:

- Proton Experimental
- Proton 10.0-4
- Proton 11.0 (Beta)
- Proton-GE
- Proton-GE 10-34

Edit: Could it be a regression caused by https://github.com/NixOS/nixpkgs/commit/1ac8d551a9e9e5bfa3b04c26b68311fd2435e6b5?
