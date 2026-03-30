From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_26.05_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Mon, 30 Mar 2026 11:27:11 +0000
Message-ID: <504935.c4154296260@nixpkgs.nixlore.dev>
In-Reply-To: <504935@nixpkgs.nixlore.dev>
References: <504935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504935#issuecomment-4154296260
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the COSMIC side: We've had no releases for the past several weeks because upstream is in the process of upgrading libcosmic (basically the entire DE) from iced v0.13 to v0.14 which will take an unspecified amount of time. I would like to get the ISO module merged but there are other blockers, which I don't think will be unblocked before 2026-04-13 so that is not an issue either.

**In my personal capacity**, if there are any non-security updates after 2026-04-27, I will just let it stay as-is and update once `nixos-unstable` is open for "breaking changes."
