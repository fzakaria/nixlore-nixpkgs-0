From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant-custom-components.alarmo: No module named 'paho'
Date: Mon, 22 Jun 2026 09:47:49 +0000
Message-ID: <534179.c4766994047@nixpkgs.nixlore.dev>
In-Reply-To: <534179@nixpkgs.nixlore.dev>
References: <534179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534179#issuecomment-4766994047
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `mqtt` to extraComponents pulls in the missing dependency
