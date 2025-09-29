From: "wirew0rm" <wirew0rm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picoscope: 7.1.46-1r4685 -> 7.2.6.7136
Date: Mon, 29 Sep 2025 09:14:20 +0000
Message-ID: <446030.r3278711955@nixpkgs.nixlore.dev>
In-Reply-To: <446030@nixpkgs.nixlore.dev>
References: <446030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446030#pullrequestreview-3278711955
X-GitHub-Login: wirew0rm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Didn't look to much into the packaging changes and I'm probably also not the right person to comment on the nix code itself, but I did a quick check with the picoscopes that I have available and everything seems to work:
https://github.com/user-attachments/assets/347c2d6c-024f-4fbd-a4ff-a66309a2326c
All of these can be opened and show data correctly and I didn't immediately notice anything that didn't work.

Thanks a lot, until now I had to resurrect some very old derivations to get a working picoscope6, which I can now hopefully drop :+1:

Reviewed-by: wirew0rm <wirew0rm@users.noreply.github.com>
