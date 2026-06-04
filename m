From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] factor: deploy script reports its path (fixes 0.101 compat) + setting 0.101 as the default
Date: Thu, 04 Jun 2026 15:15:55 +0000
Message-ID: <527945.c4623504342@nixpkgs.nixlore.dev>
In-Reply-To: <527945@nixpkgs.nixlore.dev>
References: <527945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527945#issuecomment-4623504342
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests are passing & it’s simpler, but I’m getting an issue in my downstream app/vocab about permissions `copy-resources`.

In making the tests a bit more robust & real-world-like with a vocab + app. I’m thinking the issue is now on my end. 🤞
