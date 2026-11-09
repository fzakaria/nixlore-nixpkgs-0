From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speechrecognition: disable test_openai
Date: Mon, 09 Nov 2026 02:44:55 +0000
Message-ID: <585193.r5821105815@nixpkgs.nixlore.dev>
In-Reply-To: <585193@nixpkgs.nixlore.dev>
References: <585193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585193#pullrequestreview-5821105815
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR, the fix itself looks good to me, but I have a minor nit:
Would you mind adjusting the PR title and commit message to follow our conventions by adding a python3Packages prefix, i.e. `python3Packages.speechrecognition: disable test_openai`? Thanks!
