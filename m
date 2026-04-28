From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] apache-airflow: 3.1.7 - > 3.2.1
Date: Tue, 28 Apr 2026 11:48:05 +0000
Message-ID: <511550.c4334923758@nixpkgs.nixlore.dev>
In-Reply-To: <511550@nixpkgs.nixlore.dev>
References: <511550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511550#issuecomment-4334923758
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the next python-updates will happen after branch-off

Does it mean that AF should be marked as unsafe for 26.05?

I will try to build and test it against latest master with relaxed deps, in case of success I will raise a PR with it to master and close this one.
