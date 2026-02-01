From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] various: move qt6 applications to by-name, part 2
Date: Sun, 01 Feb 2026 14:50:16 +0000
Message-ID: <485734.r3735830690@nixpkgs.nixlore.dev>
In-Reply-To: <485734@nixpkgs.nixlore.dev>
References: <485734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485734#pullrequestreview-3735830690
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, diff looks good!

Note to reviewers: this adds a rename alias for `qMasterPassword` and `qMasterPassword-wayland` but keeps the `beamerpresenter-mupdf` alias, I'm good with these.
