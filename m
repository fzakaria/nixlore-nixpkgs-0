From: "MaxWipfli" <MaxWipfli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: insync
Date: Tue, 27 Oct 2026 15:45:00 +0000
Message-ID: <576779.c6446486114@nixpkgs.nixlore.dev>
In-Reply-To: <576779@nixpkgs.nixlore.dev>
References: <576779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576779#issuecomment-6446486114
X-GitHub-Login: MaxWipfli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Side note: It seems the first part of this issue (`patchelf` failing to patch the `*.debug` file) is what is being solved here: https://github.com/NixOS/patchelf/pull/595
