From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deckboard: init at 3.1.4
Date: Sat, 10 Jan 2026 10:19:10 +0000
Message-ID: <478413.c3732336635@nixpkgs.nixlore.dev>
In-Reply-To: <478413@nixpkgs.nixlore.dev>
References: <478413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478413#issuecomment-3732336635
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've 2 suggestions:
- I think the commit where you add GuildedThorn as maintainer should come first
- It's probably better to squash the `fixup` changes into the `package init` commit instead of creating a new one
