From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice: Bibliography Database can't be updated
Date: Thu, 08 Oct 2026 20:39:58 +0000
Message-ID: <571867.c6068636624@nixpkgs.nixlore.dev>
In-Reply-To: <571867@nixpkgs.nixlore.dev>
References: <571867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571867#issuecomment-6068636624
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this, here's the log after opening an empty document, going straight to `Tools > Bibliography Database`, then in that window to `Data > Delete record` (`Data > Record` is still greyed out and I can't click it), clicking `Yes`, then on the error gui `More` and on the second error in the error list

[libreoffice.log](https://github.com/user-attachments/files/33224144/libreoffice.log)
