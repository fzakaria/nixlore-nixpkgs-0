From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchtorrent: use free torrent file for tests
Date: Tue, 28 Oct 2025 00:02:45 +0000
Message-ID: <432091.c3453873573@nixpkgs.nixlore.dev>
In-Reply-To: <432091@nixpkgs.nixlore.dev>
References: <432091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432091#issuecomment-3453873573
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe check the file integrity in postFetch and delete the files?
