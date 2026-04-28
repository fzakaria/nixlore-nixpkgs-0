From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] apache-airflow: 3.1.7 - > 3.2.1
Date: Tue, 28 Apr 2026 11:25:52 +0000
Message-ID: <511550.c4334784215@nixpkgs.nixlore.dev>
In-Reply-To: <511550@nixpkgs.nixlore.dev>
References: <511550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511550#issuecomment-4334784215
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Including packaging and mypy makes this an expensive review, since I need to do lots of test builds, which take time.

Also, please squash the two airflow bumps into one, I'm not sure why we need both of them.
