From: "scottstephens" <scottstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/83] staging-next-26.05 iteration 4 - 2026-08-02
Date: Wed, 05 Aug 2026 16:46:58 +0000
Message-ID: <548333.c5194660049@nixpkgs.nixlore.dev>
In-Reply-To: <548333@nixpkgs.nixlore.dev>
References: <548333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548333#issuecomment-5194660049
X-GitHub-Login: scottstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> Didn't pop in staging-next because it was merged directly to staging: https://github.com/NixOS/nixpkgs/pull/547031

> That's the normal workflow. You merge to staging and staging gets periodically manually merged to staging-next. https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#staging

Doh, you're right. It didn't pop in staging-next because it simply hasn't been merged to staging-next yet.

In any event, upgrading pytss fixes this. I'll have a PR shortly.
