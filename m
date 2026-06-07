From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otpclient: 4.2.0 -> 5.1.1; libcotp: 3.1.1 -> 4.1.0
Date: Sun, 07 Jun 2026 01:47:32 +0000
Message-ID: <514497.r4444202355@nixpkgs.nixlore.dev>
In-Reply-To: <514497@nixpkgs.nixlore.dev>
References: <514497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514497#pullrequestreview-4444202355
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Actually, looking at the change logs between the versions (and further testing with my own config); I **_highly_** suggest we target the latest version. There's some [particularly](https://github.com/paolostivanin/OTPClient/issues/448) [nasty](https://github.com/paolostivanin/OTPClient/issues/447) [bugs](https://github.com/paolostivanin/OTPClient/issues/446) that I managed to replicate that got fixed since v.5.0.1
