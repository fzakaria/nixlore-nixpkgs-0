From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modular-services: only emit ExecReload when there is a reload command
Date: Sun, 02 Aug 2026 12:40:53 +0000
Message-ID: <548052.r4838465764@nixpkgs.nixlore.dev>
In-Reply-To: <548052@nixpkgs.nixlore.dev>
References: <548052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548052#pullrequestreview-4838465764
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Maybe we should specify `MAINPID` as a requirement on service manager integrations, but that's a separate issue.

Reviewed-by: roberth <roberth@users.noreply.github.com>
