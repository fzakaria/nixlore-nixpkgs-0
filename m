From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyrefly: 0.28.1 -> 0.33.0
Date: Wed, 17 Sep 2025 19:01:49 +0000
Message-ID: <441113.c3304215667@nixpkgs.nixlore.dev>
In-Reply-To: <441113@nixpkgs.nixlore.dev>
References: <441113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441113#issuecomment-3304215667
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok, sorry, I missed it... It's here: [Mic92/nixpkgs-review#review-changes-for-other-operating-systemsarchitectures](https://github.com/Mic92/nixpkgs-review?tab=readme-ov-file&rgh-link-date=2025-09-17T18%3A50%3A31Z#review-changes-for-other-operating-systemsarchitectures)

You can use that for testing multiple systems locally, however I used https://github.com/Defelo/nixpkgs-review-gha which allows running the review in a GitHub Actions workflow. It's pretty simple, just fork the repo then follow the instructions in the README.

Personally, I've never been able to dedicate enough time to get cross-comp or emulation working on local nixpkgs-reviews.
