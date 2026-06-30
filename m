From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Handling the loss of overridability during by-name migrations
Date: Tue, 30 Jun 2026 21:58:23 +0000
Message-ID: <537188.c4848237793@nixpkgs.nixlore.dev>
In-Reply-To: <537188@nixpkgs.nixlore.dev>
References: <537188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537188#issuecomment-4848237793
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to keep the above neutral, but after researching for this issue, I would say I'm strongly (but not unchangeably) in favor of option three. I am interested to hear about any alternative ideas though.

Also, perhaps a new lib function could be used to make option three a little less ugly?

cc for review/thoughts, just people who I recall being vaguely around: @guylamar2006, @SuperSandro2000, @pbsds, @RossSmyth, @llakala (on performance, if you don't mind). Maybe should ping core too?
