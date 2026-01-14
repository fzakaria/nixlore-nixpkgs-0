From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssh-askpass: init at 10.2.p1
Date: Wed, 14 Jan 2026 20:39:32 +0000
Message-ID: <478773.c3751626553@nixpkgs.nixlore.dev>
In-Reply-To: <478773@nixpkgs.nixlore.dev>
References: <478773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478773#issuecomment-3751626553
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay. I agree with Morgan @numinit's feedback, and look forward to merging it when that's complete. The use of `inherit (openssh) src version` is particularly needed.
