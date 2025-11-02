From: "oTheAnalyst" <oTheAnalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbt-duckdb: init at 1.9.6
Date: Sun, 02 Nov 2025 02:22:45 +0000
Message-ID: <457151.c3477157913@nixpkgs.nixlore.dev>
In-Reply-To: <457151@nixpkgs.nixlore.dev>
References: <457151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457151#issuecomment-3477157913
X-GitHub-Login: oTheAnalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tip
> 
> _**Do not close**_ the pr!
> 
> Instead, switch to your branch, `git reset --hard c03aefac1a921e88551b75a4b6f6548884eabbd9` (it's the latest rev that I've reviewed, must still be present in your local fork) and **_only then_** `git push --force`
> 
> Tips for the future:
> 
>     1. DO NOT rebase master onto your branch (`git rebase feature master`)
> 
>     2. DO NOT merge any branches into yours, it should remain linear and arise right from the branch you're targetting (`master` in this case)
> 
> 
> Instead do (for both) `git rebase master feature`

thank you for the suggestion this cleared some confusion
