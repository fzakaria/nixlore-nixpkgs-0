From: "l1npengfih" <l1npengfih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octasine: init at 0.9.1
Date: Wed, 23 Jul 2025 15:04:35 +0000
Message-ID: <427753.c3109032305@nixpkgs.nixlore.dev>
In-Reply-To: <427753@nixpkgs.nixlore.dev>
References: <427753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427753#issuecomment-3109032305
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For me, it runs the GUI with `octasine-cli run-gui`, without audio, but IIUC, that is how it is supposed to work, right? I can run the clap plugin in BitWig, it has audio and I can change parameters trough the BitWig-generated controls, but I don't get the GUI.
> 
> How did you test this?

The CLI is meant to run without audio

I tested in reaper, got it to output a simple melody with the GUI. I'll go back and check on Bitwig.
