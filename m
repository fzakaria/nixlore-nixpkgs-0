From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] python3Packages.{langchain,langgraph}: bump
Date: Tue, 30 Jun 2026 15:41:15 +0000
Message-ID: <531801.c4845336283@nixpkgs.nixlore.dev>
In-Reply-To: <531801@nixpkgs.nixlore.dev>
References: <531801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531801#issuecomment-4845336283
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we somehow speed up the langgraph-checkpoint-postgres tests? They take for me like 30 minutes and then one fails. 😅

@SuperSandro2000 What system is this? Also, there's a top 5 tests durations table printed at the end which would be helpful.

FYI, I don't see this problem on my machines. Could it be a system load issue that the tests are handling poorly?
