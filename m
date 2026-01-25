From: "bittner" <bittner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fresh-editor: 0.1.87 -> 0.1.88
Date: Sun, 25 Jan 2026 11:11:21 +0000
Message-ID: <483133.c3796452279@nixpkgs.nixlore.dev>
In-Reply-To: <483133@nixpkgs.nixlore.dev>
References: <483133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483133#issuecomment-3796452279
X-GitHub-Login: bittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you see where the settings are read? Maybe we could patch the code changing the default from true to false? That might be sufficient.
