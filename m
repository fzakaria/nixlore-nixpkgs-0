From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libks: Enable tests, adopt by NGI team
Date: Tue, 21 Oct 2025 17:43:46 +0000
Message-ID: <451960.c3428238219@nixpkgs.nixlore.dev>
In-Reply-To: <451960@nixpkgs.nixlore.dev>
References: <451960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451960#issuecomment-3428238219
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> maybe it has an issue specifically the community runner (the amount of threads it spins up is equal to a multitude of the system's core count, maybe it's just more than upstream ever tested with)

The community builder has the same 80 core cpu as hydra builders.
