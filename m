From: "s0me1newithhand7s" <s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] statime: 0.4.0 -> 0.5.0
Date: Fri, 04 Dec 2026 03:07:03 +0000
Message-ID: <597179.c7399710865@nixpkgs.nixlore.dev>
In-Reply-To: <597179@nixpkgs.nixlore.dev>
References: <597179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597179#issuecomment-7399710865
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looking at https://trifectatech.org/blog/new-name-for-ntpd-rs-statime/
statime as ptp library is about to be archived, if not archived already
after merge i suppose it's better to leave this package in 26.05, and before 27.05 warn users with `throw` about merge of ntpd-rs and statime into statime
