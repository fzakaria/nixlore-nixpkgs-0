From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] endlessh-go: 2026.0328.0 -> 2026.0730.0
Date: Sun, 02 Aug 2026 19:15:23 +0000
Message-ID: <547660.r4839514869@nixpkgs.nixlore.dev>
In-Reply-To: <547660@nixpkgs.nixlore.dev>
References: <547660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547660#pullrequestreview-4839514869
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Require nixos module changes:
```
  -enable_prometheus
        Enable prometheus (deprecated, use prometheus_enabled)
```
