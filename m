From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome-device-builder: init at 1.6.1
Date: Thu, 23 Jul 2026 08:53:30 +0000
Message-ID: <535285.c5056359203@nixpkgs.nixlore.dev>
In-Reply-To: <535285@nixpkgs.nixlore.dev>
References: <535285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535285#issuecomment-5056359203
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt While I understand the sentiment, I am somewhat frustrated since I put in a lot of effort to track the recent rapid upstream ESPHome changes. And there are a still a few more pending changes I'd like to address such as switching the NixOS module over to the new dashboard. I'd like to contribute more of these required changes, but the baseline PR lying around is making me hesitant.
One ESPHome maintainer already approved this PR, the others haven't commented yet (which is also fine of course, everyone has varying amounts of time). But I feel like the PR is in a pretty good state, especially since the core functionality (the device builder itself) has been working perfectly fine since day 1, and the packaging issues raised by @dotlambda have been addressed as far as I can see.

Sorry for being a bit impatient, I know everyone is unhappy about the current Nixpkgs lack of reviewers situation... (definitely not meant as a criticism of you or anything)
