From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Passage: Add plugin passthru
Date: Thu, 25 Jun 2026 15:58:19 +0000
Message-ID: <524417.c4801490568@nixpkgs.nixlore.dev>
In-Reply-To: <524417@nixpkgs.nixlore.dev>
References: <524417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524417#issuecomment-4801490568
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That will definitely create smaller churn. One of the goals I had in mind was to create parity with pass, so user experience whenever one switches stays consistent.

So what i'd love to see is reusing the `pass`-stuff in here ,but this is something we need to align with cc @fpletz @tadfisher @ryan4yin .

Not sure how active these people are, I'd say if necessary, we cna push through if there's nothing happeningo n that end.

For the age-part, is it better to actually repackage or override existing plugins? :thinking:
