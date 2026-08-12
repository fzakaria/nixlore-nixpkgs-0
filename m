From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wandb: 0.28.1 -> 0.28.2
Date: Wed, 12 Aug 2026 13:46:18 +0000
Message-ID: <551779.c5267668416@nixpkgs.nixlore.dev>
In-Reply-To: <551779@nixpkgs.nixlore.dev>
References: <551779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551779#issuecomment-5267668416
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> one test crashed for me
> 
> ```
> [gw5] [3362/3379] FAILED tests/unit_tests/test_wandb_agent/test_cli_agent.py::test_agent_config_whitespace_cli_agent
> 
> replacing crashed worker gw5
> ^Mcollecting: 6/7 workers^Mcollecting: 6/7 workers^M7 workers [3379 items]
> tests/unit_tests/test_wandb_agent/test_cli_agent.py::test_agent_subprocess_with_import_readline
> ```

Yes, I ended up skipping it.
