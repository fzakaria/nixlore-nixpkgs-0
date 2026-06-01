From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: use baseUrl from official install script
Date: Mon, 01 Jun 2026 06:08:41 +0000
Message-ID: <526399.r4398796888@nixpkgs.nixlore.dev>
In-Reply-To: <526399@nixpkgs.nixlore.dev>
References: <526399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526399#pullrequestreview-4398796888
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, verified the install.sh from claude.ai uses:

```
DOWNLOAD_BASE_URL="https://downloads.claude.ai/claude-code-releases"
```

Reviewed-by: markus1189 <markus1189@users.noreply.github.com>
