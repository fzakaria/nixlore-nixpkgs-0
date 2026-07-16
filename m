From: "tiferrei" <tiferrei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mas: add updateScript
Date: Thu, 16 Jul 2026 17:26:33 +0000
Message-ID: <509753.c4994751370@nixpkgs.nixlore.dev>
In-Reply-To: <509753@nixpkgs.nixlore.dev>
References: <509753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509753#issuecomment-4994751370
X-GitHub-Login: tiferrei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @llakala! I have rebased with the x86 drop. This allowed me to simplify the script. I tested again by artificially downgrading mas, and the update script successfully brought it back to 7.0.0.
