From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: picard
Date: Sun, 03 May 2026 07:04:36 +0000
Message-ID: <515736.c4365617586@nixpkgs.nixlore.dev>
In-Reply-To: <515736@nixpkgs.nixlore.dev>
References: <515736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515736#issuecomment-4365617586
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@josh-sukheja if you could make an effort to verify that with both of the PRs linked above merged upon branch master, `picard` launches fine and is functional, it'd be nice. `chromaprint` changes cause many rebuilds but to rebuild `picard` with it wouldn't be too expensive for you.
