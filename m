From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] sysprof: fix loongarch64-linux build
Date: Wed, 04 Nov 2026 09:35:07 +0000
Message-ID: <581777.r5766296024@nixpkgs.nixlore.dev>
In-Reply-To: <581777@nixpkgs.nixlore.dev>
References: <581777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581777#pullrequestreview-5766296024
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- I cannot reproduce the failure (lack of hardware), but disabling `tests` should be fine because we're currently not running these tests anyway

Thanks, and good to hear that GNOME 51 seems doable on loongarch64.

Reviewed-by: thunze <thunze@users.noreply.github.com>
