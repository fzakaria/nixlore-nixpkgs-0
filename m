From: "mara004" <mara004@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pdfium: init at 7749; pdfium-binaries: alias to pdfium; pdfium-binaries-v8: drop
Date: Sun, 23 Aug 2026 19:07:16 +0000
Message-ID: <513864.c5387926751@nixpkgs.nixlore.dev>
In-Reply-To: <513864@nixpkgs.nixlore.dev>
References: <513864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513864#issuecomment-5387926751
X-GitHub-Login: mara004
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the info, this might be something to be fixed upstream. Maybe try/except wrap it and return on OSError?
