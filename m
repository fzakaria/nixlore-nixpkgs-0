From: "telometto" <telometto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qmk_hid, qmk-udev-rules: update versions, add telometto as maintainer
Date: Fri, 02 Oct 2026 08:34:03 +0000
Message-ID: <517243.c5948281282@nixpkgs.nixlore.dev>
In-Reply-To: <517243@nixpkgs.nixlore.dev>
References: <517243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517243#issuecomment-5948281282
X-GitHub-Login: telometto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please rebase

@SuperSandro2000 Rebased onto current master and addressed @kaezrr feedback: `qmk-udev-rules` is now `0.1.23` with the `qmk_id`'s store path fixed. CI passes, and `nixpkgs-review` successfully built both packages on `x86_64-linux`; the report is posted above. Could you re-review and merge?
