From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citron-emu: init at version 0.12.25
Date: Fri, 30 Jan 2026 15:55:20 +0000
Message-ID: <482846.c3824432287@nixpkgs.nixlore.dev>
In-Reply-To: <482846@nixpkgs.nixlore.dev>
References: <482846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482846#issuecomment-3824432287
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ok small question then, the torzu package I based by work on was in nixpkgs before and maintained by the same person, after the removal of torzu it was reuploaded under gpl3. In this case what license do we base the work on?

If you based the work on the removed nixpkgs code then it's under the MIT license. If the person just reuploaded the same file in their repo then it's still MIT. If the person made substantial changes to the recipe then those changes are released under the GPL license.
