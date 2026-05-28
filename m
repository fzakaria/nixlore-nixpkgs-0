From: "chpatrick" <chpatrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: fix rpath on darwin
Date: Thu, 28 May 2026 10:08:22 +0000
Message-ID: <525092.c4562943344@nixpkgs.nixlore.dev>
In-Reply-To: <525092@nixpkgs.nixlore.dev>
References: <525092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525092#issuecomment-4562943344
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

COLMAP on Darwin: https://github.com/NixOS/nixpkgs/pull/524173

But I'm not sure how any other Darwin package could link against it before.

On Thu, 28 May 2026, 07.50 Christian Kögler, ***@***.***>
wrote:

> *ck3d* left a comment (NixOS/nixpkgs#525092)
> <https://github.com/NixOS/nixpkgs/pull/525092#issuecomment-4561177042>
>
> Which packages benefit from this fix?
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/525092?email_source=notifications&email_token=AAGLJTZTYDDXVZNHRAQXLLD447HRZA5CNFSNUABFM5UWIORPF5TWS5BNNB2WEL2JONZXKZKDN5WW2ZLOOQXTINJWGEYTONZQGQZKM4TFMFZW63VGMF2XI2DPOKSWK5TFNZ2KYZTPN52GK4S7MNWGSY3L#issuecomment-4561177042>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAGLJT6KDRAVQ75CVKQK7DT447HRZAVCNFSM6AAAAACZQDM7MKVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHM2DKNRRGE3TOMBUGI>
> .
> Triage notifications, keep track of coding agent tasks and review pull
> requests on the go with GitHub Mobile for iOS
> <https://github.com/notifications/mobile/ios/AAGLJT5DT5R4HU3KT3735VT447HRZA5CNFSNUABFM5UWIORPF5TWS5BNNB2WEL2JONZXKZKDN5WW2ZLOOQXTINJWGEYTONZQGQZKM4TFMFZW63VGMF2XI2DPOKSWK5TFNZ2KUZTPN52GK4S7NFXXG>
> and Android
> <https://github.com/notifications/mobile/android/AAGLJT4TXOPC7Q6DQGOVKUD447HRZA5CNFSNUABFM5UWIORPF5TWS5BNNB2WEL2JONZXKZKDN5WW2ZLOOQXTINJWGEYTONZQGQZKM4TFMFZW63VGMF2XI2DPOKSWK5TFNZ2K4ZTPN52GK4S7MFXGI4TPNFSA>.
> Download it today!
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>
