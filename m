From: "av-gal" <av-gal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autobrr: 1.89.0 -> 1.90.0
Date: Sat, 07 Nov 2026 12:00:03 +0000
Message-ID: <583939.c6706659775@nixpkgs.nixlore.dev>
In-Reply-To: <583939@nixpkgs.nixlore.dev>
References: <583939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583939#issuecomment-6706659775
X-GitHub-Login: av-gal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/nixpkgs-merge-bot merge

On Sat, Nov 7, 2026, 4:10 AM Yiyu Zhou ***@***.***> wrote:

> *yzhou216* left a comment (NixOS/nixpkgs#583939)
> <https://github.com/NixOS/nixpkgs/pull/583939#issuecomment-6704887071>
> ✅ nixpkgs-review result
>
> Generated using nixpkgs-review-gha
> <https://github.com/Defelo/nixpkgs-review-gha> (fc5210b
> <https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2>
> )
>
> Command: nixpkgs-review pr 583939
> Commit: bece02a804b920629778fa22bd03b532dd77113f
> <https://github.com/NixOS/nixpkgs/commit/bece02a804b920629778fa22bd03b532dd77113f>
> (subsequent changes
> <https://github.com/NixOS/nixpkgs/compare/bece02a804b920629778fa22bd03b532dd77113f..pull/583939/head>
> )
> Merge: e4e7324d0a9b7a4cb1ae334b7a2b56bce46a7256
> <https://github.com/NixOS/nixpkgs/commit/e4e7324d0a9b7a4cb1ae334b7a2b56bce46a7256>
>
> Logs:
> https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42357452106/attempts/1
> Download packages from cache:
>
>    - x86_64-linux
>
>    nix-store -r \
>      --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
>      --option trusted-public-keys '    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=  ' \
>      /nix/store/mmfxd1gbynhz6zgj685xs9jqvd45wph4-autobrr-1.90.0
>
>    - aarch64-linux
>
>    nix-store -r \
>      --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
>      --option trusted-public-keys '    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=  ' \
>      /nix/store/cfphkql57dxkb5ydcnq89jx8xsw3dh93-autobrr-1.90.0
>
>    - aarch64-darwin
>
>    nix-store -r \
>      --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
>      --option trusted-public-keys '    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=  ' \
>      /nix/store/27h408s95d7pjdpxj62rbz1c8ksx9208-autobrr-1.90.0
>
>
> ------------------------------
> x86_64-linux ✅ 1 package built:
>
>    - autobrr
>
> ------------------------------
> aarch64-linux ✅ 1 package built:
>
>    - autobrr
>
> ------------------------------
> aarch64-darwin (sandbox = true) ✅ 1 package built:
>
>    - autobrr
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/583939?email_source=notifications&email_token=AHV6NDSKZGJVYFSVAMZ54KL5X3RHTA5CNFSNUABFM5UWIORPF5TWS5BNNB2WEL2JONZXKZKDN5WW2ZLOOQXTMNZQGQ4DQNZQG4Y2M4TFMFZW63VHNVSW45DJN5XKKZLWMVXHJLDGN5XXIZLSL5RWY2LDNM#issuecomment-6704887071>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AHV6NDRZFD3PVXXKC7YPV6L5X3RHTAVCNFSNUABDKJSXA33TNF2G64TZHM2DKNBSG4YTMO2JONZXKZJ3GYZDIMBRGQ2TQMJXUF3AE>
> .
> Triage notifications, keep track of coding agent tasks and review pull
> requests on the go with GitHub Mobile for iOS
> <https://github.com/notifications/mobile/ios/AHV6NDRMCEAHKON2CJ56ON35X3RHTA5CNFSNUABFM5UWIORPF5TWS5BNNB2WEL2JONZXKZKDN5WW2ZLOOQXTMNZQGQ4DQNZQG4Y2M4TFMFZW63VHNVSW45DJN5XKKZLWMVXHJKTGN5XXIZLSL5UW64Y>
> and Android
> <https://github.com/notifications/mobile/android/AHV6NDXCASK3MAMRIQMSQTD5X3RHTA5CNFSNUABFM5UWIORPF5TWS5BNNB2WEL2JONZXKZKDN5WW2ZLOOQXTMNZQGQ4DQNZQG4Y2M4TFMFZW63VHNVSW45DJN5XKKZLWMVXHJLTGN5XXIZLSL5QW4ZDSN5UWI>.
> Download it today!
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
