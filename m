From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI rebuild guard should use a blocking review
Date: Sun, 05 Apr 2026 15:46:13 +0000
Message-ID: <506642.c4189084030@nixpkgs.nixlore.dev>
In-Reply-To: <506642@nixpkgs.nixlore.dev>
References: <506642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506642#issuecomment-4189084030
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I'm pretty against combining it altogether. Our current system seems better than that. The job of managing more than one low-permission credential seems pretty doable.
