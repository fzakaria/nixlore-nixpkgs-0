From: "airone01" <airone01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arduino-ide: Build from source
Date: Sat, 16 May 2026 19:41:41 +0000
Message-ID: <433319.c4467917829@nixpkgs.nixlore.dev>
In-Reply-To: <433319@nixpkgs.nixlore.dev>
References: <433319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433319#issuecomment-4467917829
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For posterity, `arduino-ide` [builds with an ancient version of `electron`](https://github.com/arduino/arduino-ide/blob/168e964d3c05659e94762f6d8b86d3265325871c/electron-app/package.json#L31), v30.
