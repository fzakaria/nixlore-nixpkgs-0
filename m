From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] millennium: init at 3.6.2
Date: Fri, 10 Jul 2026 18:46:16 +0000
Message-ID: <538226.c4938473911@nixpkgs.nixlore.dev>
In-Reply-To: <538226@nixpkgs.nixlore.dev>
References: <538226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538226#issuecomment-4938473911
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You'd use the function form of `override`, which passes the existing values as an argument.
