From: "VTimofeenko" <VTimofeenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: snowflake-cli: check phase fails against typer 0.25 / click 8.3 / pydantic 2.13
Date: Fri, 24 Jul 2026 21:34:29 +0000
Message-ID: <543941.c5074638053@nixpkgs.nixlore.dev>
In-Reply-To: <543941@nixpkgs.nixlore.dev>
References: <543941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543941#issuecomment-5074638053
X-GitHub-Login: VTimofeenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`snowflake-connector-python` bump is up in #545397 . [Snowflake released an advisory today](https://community.snowflake.com/s/article/Snowflake-Clients-Vulnerability-Advisory) asking everyone to upgrade. I have the new `snowflake-cli` code ready and tested, will submit another PR once that one is merged.
