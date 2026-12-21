Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883436;
	b=jGOGs5guIWf8J8O72mCQDsfBoWHhxNS1ArIyG/OLZ+s5m5LfHAh24rPRUXIAqnfSEX1x
	 bEepHaPaiFCsb8A92VTffTUDF1MHkWl/MQ27P+IhLlZ+2LlM3IR8ihC4IX9gkNGD+U929
	 yMn0ybtjcfR5Bp9Zj9/gTkWRTZhiE/GidSjotNUWJ7vHzUU8A1ro+ainBO8aVYbxKjMTC
	 NnQeD8Jay6Gt57OBVVZ28izp02dJ0JFKL9u0OsUOXxioCAY345C/Du5rZ4nUobl+MXx8O
	 8WgKkH7HRfHbFt3D9MRogT+R83rHd8VQm3id52JukxDTEdOcLJdBemJLcU2RyCHB/nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883436;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=29wQLBK9lLCjfZmmvXLwHvnM5Y7wnL/cUWNDgpL4ZfE=;
	b=CWhOmQxeFPj2GxucuOh2k8OFJqa3OPOEfj7UBMbh8bLoVsfDqwiMv5aENYYBF+/d2Zml
	 bxltvCutbriMh3zP2eiOQU1C+3lpP96rNn61QZQihtwfIz82H6NExg8BBetmErXyXa0K+
	 t43pnqemhDpCxwN7acXdnzo2tRC//Uiyr+HJDlVwq17cZbFqlp1cc3ICGYHhN0zD++D3j
	 nmECfbiFyKQd04zCB7jLmR9VlZLbOW4pn4/RtsJ7EUNAA9/572ZEXTg+ik2j7D4MuJGSX
	 SW5dIGEwEM/N71JCgEQO2qxO+EBHJQqE7zVW5jVTF2FlhJ/G/Cq0IgR5Q+m4fhWNPOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ThOUCSEv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D87C2606A681;
	Mon, 21 Dec 2026 20:03:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ThOUCSEv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7842A1F000DA;
	Mon, 21 Dec 2026 20:03:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797883436;
	bh=29wQLBK9lLCjfZmmvXLwHvnM5Y7wnL/cUWNDgpL4ZfE=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=ThOUCSEvwUXomU6cQ4wZ1lxVLltH4scTHgTvVEyviBCD6RiuSHB0fyFmsXVsYwBo6
	 0HJA7P14vWhDmWDNXA8cLBwBx0fEQ90RXlowaUSFTY64HD+yZK6pmZGT3gngF4FWgO
	 0n5gVZmk9q4K8Djo3WL2oOO+waTRFMnHq/b+/GUN4+UZ10NL5TdlXK16jvMNt3Ptbo
	 h6HLLmtSlZYbF9X7gyJAw2MUsbiJyFwbWyBXR+21//Op5gjBgD3BYWotXmRxGx9rsI
	 jsK2YJPLZj8iXJTPSwtYyu7Jqmsvuc54rZVy4mQqkK8wXDlD/QLiJi+9WrTxt6afXY
	 gr7Qj8Bkwwccg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FC353808236;
	Mon, 21 Dec 2026 20:03:56 +0000 (UTC)
Subject: Re: [GIT PULL] Performance events updates for v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <ayZdPLfnzsOB_tVM@gmail.com>
References: <ayZdPLfnzsOB_tVM@gmail.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <ayZdPLfnzsOB_tVM@gmail.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git perf-core-2026-12-19
X-PR-Tracked-Commit-Id: d3d51ef346fbc48a34b08a2e551a1fcb0bff7a52
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: addf1ea39b5c1afaa109646b39a960a8f02fc70f
Message-Id: <179788343516.374646.3835231568024475117.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 20:03:55 +0000
To: Ingo Molnar <mingo@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org, Peter Zijlstra <peterz@infradead.org>, Arnaldo Carvalho de Melo <acme@redhat.com>, Jiri Olsa <jolsa@kernel.org>, Alexander Shishkin <alexander.shishkin@linux.intel.com>, Mark Rutland <mark.rutland@arm.com>, Namhyung Kim <namhyung@kernel.org>, linux-perf-users@vger.kernel.org, Sean Christopherson <seanjc@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sat, 19 Dec 2026 11:32:28 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git perf-core-2026-12-19

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/addf1ea39b5c1afaa109646b39a960a8f02fc70f

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
