From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: specify default-user-shell
Date: Tue, 04 Nov 2025 23:23:16 +0000
Message-ID: <458591.c3488356375@nixpkgs.nixlore.dev>
In-Reply-To: <458591@nixpkgs.nixlore.dev>
References: <458591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458591#issuecomment-3488356375
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's [failing to run nixfmt](https://github.com/NixOS/nixpkgs/actions/runs/19085853761/job/54525779818) due to a hash mismatch?

![image](https://github.com/user-attachments/assets/c734b19a-e1b3-4c71-a799-2475d1159493)

The code is definitely properly formatted because [the check passed for the PR](https://github.com/NixOS/nixpkgs/actions/runs/19082277017/job/54513825947?pr=458591). Not sure what to do here...
