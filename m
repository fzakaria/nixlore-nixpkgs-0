From: "Noodlez1232" <Noodlez1232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor + 2.1.1867 -> 2.4.2373; suwayomi-webui: init at 20260929.01
Date: Sat, 31 Oct 2026 23:23:11 +0000
Message-ID: <560397.c6550532772@nixpkgs.nixlore.dev>
In-Reply-To: <560397@nixpkgs.nixlore.dev>
References: <560397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560397#issuecomment-6550532772
X-GitHub-Login: Noodlez1232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream (seen [here in Suwayomi-Tsumiru](https://github.com/Suwayomi/Suwayomi-Tsumiru/pull/684), but confirmed in the official discord) is going to be deprecating `basic_auth`.

Should we set the default to `simple_login`?
