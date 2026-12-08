From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium,chromedriver: 158.0.8127.107 -> 159.0.8154.58
Date: Tue, 08 Dec 2026 21:13:33 +0000
Message-ID: <599569.c7531438474@nixpkgs.nixlore.dev>
In-Reply-To: <599569@nixpkgs.nixlore.dev>
References: <599569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599569#issuecomment-7531438474
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @marcin-serwin for the `gn` commit (739c7841fd41f9020189b445bdaa9aa85aedbb0e). Given the nature of chromium bumps, I will not be able to wait for your review before merging this. We can always fix it later in a follow-up PR, even if it's annoying that the follow-up PR would also need to be backported to `release-26.05` and `release-26.11`.
