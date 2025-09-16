From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: goldwarden: abandoned and dead (?) package
Date: Tue, 16 Sep 2025 16:09:30 +0000
Message-ID: <443354.c3299451662@nixpkgs.nixlore.dev>
In-Reply-To: <443354@nixpkgs.nixlore.dev>
References: <443354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443354#issuecomment-3299451662
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would not make goldwarden an alias to official clients, but to `throw` an error instead. It would be inappropriate to make it an alias, as users should determine the best course of action for themselves.
