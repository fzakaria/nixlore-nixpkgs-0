From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlit-tui: init at 1.0.1
Date: Thu, 18 Dec 2025 23:13:21 +0000
Message-ID: <472154.rc2632949003@nixpkgs.nixlore.dev>
In-Reply-To: <472154@nixpkgs.nixlore.dev>
References: <472154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472154#discussion_r2632949003
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
> @@ -32,6 +32,8 @@
>  
>  - [Komodo Periphery](https://github.com/moghtech/komodo), a multi-server Docker and Git deployment agent by Komodo. Available as [services.komodo-periphery](#opt-services.komodo-periphery.enable).
>  
> +- [sqlit-tui](https://github.com/Maxteabag/sqlit), the lazygit of SQL databases - a lightweight TUI for SQL Server, PostgreSQL, MySQL, SQLite, and more.
> +

```suggestion
```
Package additions do not need to be on the changelog. Only new NixOS modules need to be.
