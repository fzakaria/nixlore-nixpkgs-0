From: "frlan" <frlan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: homebank: crash when opening split transaction dialog
Date: Thu, 03 Dec 2026 12:59:35 +0000
Message-ID: <597039.c7379151213@nixpkgs.nixlore.dev>
In-Reply-To: <597039@nixpkgs.nixlore.dev>
References: <597039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597039#issuecomment-7379151213
X-GitHub-Login: frlan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, 

I think this might be caused by upstream bug #2169055 which is in 5.10.4 fixed. Would you mind to verify it with e.g. https://github.com/NixOS/nixpkgs/pull/595504 

Thanks,
Frank

P.S. Upstream changelog https://www.gethomebank.org/ChangeLog
