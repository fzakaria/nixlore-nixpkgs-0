From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyrefly: 1.4.1 -> 1.5.2
Date: Sun, 06 Dec 2026 21:38:01 +0000
Message-ID: <595980.c7465418035@nixpkgs.nixlore.dev>
In-Reply-To: <595980@nixpkgs.nixlore.dev>
References: <595980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595980#issuecomment-7465418035
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206213801.bjy6Tx33xam9nM8WCYWhTFo0lRqjChaNbJBQ1O0jXOY@z>

Alright I have no idea how to fix this

On Sun, Dec 6, 2026 at 1:37 PM nixpkgs-review-gha ***@***.***>
wrote:

> *nixpkgs-review-gha* left a comment (NixOS/nixpkgs#595980)
> <https://github.com/NixOS/nixpkgs/pull/595980#issuecomment-7465400846>
> ❌ nixpkgs-review result
>
> Generated using nixpkgs-review-gha
> <https://github.com/Defelo/nixpkgs-review-gha> (dfefdaa
> <https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf>
> )
>
> Command: nixpkgs-review pr 595980
> Commit: e29b6b050bad14607252f69976aea8e532cd3102
> <https://github.com/NixOS/nixpkgs/commit/e29b6b050bad14607252f69976aea8e532cd3102>
> (subsequent changes
> <https://github.com/NixOS/nixpkgs/compare/e29b6b050bad14607252f69976aea8e532cd3102..pull/595980/head>
> )
> Merge: f1a5e309f1df8a91704f74cc5ccf6b81fb941b04
> <https://github.com/NixOS/nixpkgs/commit/f1a5e309f1df8a91704f74cc5ccf6b81fb941b04>
>
> Triggered by @evanwporter <https://github.com/evanwporter> (115374841)
> Logs:
> https://github.com/evanwporter/nixpkgs-review-gha/actions/runs/47696914371/attempts/1
> ------------------------------
> x86_64-linux✅ 7 packages built:
>
>    - pyrefly
>    - python313Packages.shacl2code
>    - python313Packages.spdx-python-model
>    - python314Packages.shacl2code
>    - python314Packages.spdx-python-model
>    - vscode-extensions.meta.pyrefly
>    - sbom-cve-check
>
> ------------------------------
> aarch64-linux❌ 7 packages failed to build:
>
>    - pyrefly
>    - python314Packages.shacl2code
>    - python314Packages.spdx-python-model
>    - sbom-cve-check
>    - vscode-extensions.meta.pyrefly
>    - python313Packages.shacl2code
>    - python313Packages.spdx-python-model
>
> ------------------------------
> aarch64-darwin (sandbox = relaxed)✅ 7 packages built:
>
>    - pyrefly
>    - python313Packages.shacl2code
>    - python313Packages.spdx-python-model
>    - python314Packages.shacl2code
>    - python314Packages.spdx-python-model
>    - sbom-cve-check
>    - vscode-extensions.meta.pyrefly
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/595980#issuecomment-7465400846> or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/A3QHV6MFW6ZPOIZD4KSMZNT54XGQXBFGORXXA2LDOOJYFJLWMFWHKZNHGQ2TIMRXGE3KI5DZOBS2U4TFOBXXG2LUN5ZHTAVFOZQWY5LFVI3DOMJUGQ2TMOBTGCSHI6LQMWSWS43TOVSYFJLWMFWHKZNKGU2TQMBWG44TIMRQUR2HS4DFVRYHK3DML5ZGK4LVMVZXJKTBOR2HE2LCOV2GK44ZQKSXMYLMOVS2I5DSOVS2I3TBNVS3W5DIOJSWCZC7OBQXE5DJMNUXAYLOORPWCY3UNF3GS5DZQKSXMYLMOVS2I5DSOVS2I3TBNVS2453BORRWQX3BMN2GS5TJOR4YFJLWMFWHKZNMOB2WY3C7OJSXC5LFON2KI3TBNVS2W5DIOJSWCZC7OR4XAZMCUV3GC3DVMWUTEOBWGEYTGOBVGGSG4YLNMWUGCY3UN5ZF62LEQKSXMYLMOVS2SMRZGAYTEMRYGE42I3TBNVS2S2DBONPWYYLCMVWIFJLWMFWHKZNJG4ZTCNZTGM4TEM5ENZQW2ZNJNBQXGX3MMFRGK3ECUV3GC3DVMWUTOMZRG4ZTKMRSGKSG4YLNMWUWQYLTL5WGCYTFNSBKK5TBNR2WLKJXGQYDOMJUHEYTJJDOMFWWLKLIMFZV63DBMJSWZAVFOZQWY5LFVMYTCNJUGQ4TMMJYG44KI3TBNVS2S2DBONPWYYLCMVWKY43VMJVGKY3UL52HS4DFVREXG43VMVBW63LNMVXHJJ3UOJUWOZ3FOKTGG4TFMF2GK>
> .
> You are receiving this email because you were mentioned.
>
> Triage notifications on the go with GitHub Mobile for iOS
> <https://apps.apple.com/app/apple-store/id1477376905?ct=notification-email&mt=8&pt=524675>
> or Android
> <https://play.google.com/store/apps/details?id=com.github.android&referrer=utm_campaign%3Dnotification-email%26utm_medium%3Demail%26utm_source%3Dgithub>
> .
>
>
