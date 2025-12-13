From: "cybardev" <cybardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quantframe: 1.5.9 -> 1.5.10
Date: Sat, 13 Dec 2025 00:42:14 +0000
Message-ID: <470219.c3648615639@nixpkgs.nixlore.dev>
In-Reply-To: <470219@nixpkgs.nixlore.dev>
References: <470219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470219#issuecomment-3648615639
X-GitHub-Login: cybardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needs fix upstream I think.
Here's one example:
- NPM has tauri 2.0.0 here: <https://github.com/Kenya-DK/quantframe-react/blob/a4a86bec8dc01e235f3a131c38d444f1d0462603/package.json#L28>
- cargo has tauri 2.6.2 here: <https://github.com/Kenya-DK/quantframe-react/blob/a4a86bec8dc01e235f3a131c38d444f1d0462603/src-tauri/Cargo.lock#L6095>
