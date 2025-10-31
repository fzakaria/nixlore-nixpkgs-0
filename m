From: "mateowoetam" <mateowoetam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Request: Calamares FileSystemType Chooser
Date: Fri, 31 Oct 2025 01:49:51 +0000
Message-ID: <457135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457135
X-GitHub-Login: mateowoetam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to propose that the Calamares installer allows users to choose the file system type without having to go for the 'Manual Partitioning' option. This would make it easier for users to install NixOS with other file systems other than ext4.
I propose something like this:

https://github.com/user-attachments/assets/c8f54934-58fe-4c58-962f-6d375d8d6cc7

I mainly want to be able to choose btrfs on the installer without having to go into the manual partitioning just to do that. Also, if you do decide to add btrfs I would appreciate it if it did the file system with subvolumes.

@vlinkz

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/457135
