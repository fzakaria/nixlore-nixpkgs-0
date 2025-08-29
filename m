From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrony: 4.7 -> 4.8
Date: Fri, 29 Aug 2025 12:58:55 +0000
Message-ID: <437731.c3236960972@nixpkgs.nixlore.dev>
In-Reply-To: <437731@nixpkgs.nixlore.dev>
References: <437731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437731#issuecomment-3236960972
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `error: SQLite database '/build/tmp.MqC3UdMrl9/db/db.sqlite' is busy` is not something to fix in this PR and would be solved by rerunning it, not sure how to retrigger it, though.
