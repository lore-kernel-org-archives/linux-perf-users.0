Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798049498;
	b=SuiHIpuQ5RUEryQl7Vgoadx9ECJ7RDzmcFtb7CXvsdcjWuwx1ZuRS8vuKlJq0+27mqfC
	 Qm7srNRkd2GGTtoSa5ayKcE61TA2LylM0BliTdNdaLjVk+0bbP0BwsUMaoLvaXI//4QSu
	 xAj9SgEoriAMXHr8+0L33D32i/D1I+/aktVvuVN0NvKaFcjOhnDE8vP9JPYI0NVmJfE1E
	 gMQY/KNfpubWfVmkOSYtDUArgaP/k5PQxF4xkKw89vuIe8L8ZeRikocEeEB3v/WPYrpSb
	 YAu1LyMV661pWpGi4ieinYYzlzmBvqZyv1huNm9XHgFnH2br4JBoHitbIxFBeYp0eig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798049498;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=bEqeJN6uxY3SOjlOzwSXv2bGxfbUsrG9eNJVQz14+9U=;
	b=dSV9aRSK3ahtT1X7Aa2A2U7Xp4VrLzBe9cYuap5geCVFtaWGhauLOSyErhHQXmLg/UxN
	 xSXAqLJB3d1DxcE7vqfCEARRdXEytkXlRfxDtMSUuWfAvU0FLOaHGR3OrVPnUtaV0uejV
	 ZcXJ5X5e9ZLGz3gp/U8z57WKNsK4EuCsakKrgW5m+VwioVbk21qEHm0pUuqwbA7ZKuwWr
	 6rLeRALvrNuEWwoJqPqiOblPG/3ddzVnKi/Ix5xMny+3kwK7nrGs330DxiA7PGZku9fe2
	 BdsN8vt+INWXRVAviLLWNMumOVsrJbdUOxBkPZMv6Mdf2pUA39Blb+F0FHV3bPjTf7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FqD8BIAl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D2E5606A31A;
	Wed, 23 Dec 2026 18:11:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FqD8BIAl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA3F31F000DA;
	Wed, 23 Dec 2026 18:11:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798049498;
	bh=bEqeJN6uxY3SOjlOzwSXv2bGxfbUsrG9eNJVQz14+9U=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=FqD8BIAl46Bj9WTwMDl1Ob+E6mLyz2dqK1dIKM7sbMYUObWN1IcDnmzuvu/U05+hQ
	 GOwKUtaKvLX16QwnDU/SWtPcP665FapsM5ethIu1FDUN5v1ZzM7V6Xcf6F3YHaA3w6
	 12rb46Y5uiifU4aZAuYH6XmtBk4UnSd2k8P/G+8/730exGuWqcl48QXchxY8LtHJfq
	 StDq2jKkBTzbDGFJCezVe47J8WWShaUOgAD/8v1pVWevl9TBL8YMqNM3QKpjaDTM75
	 uQskRViZYbAlVlq92M6yrKc8J97rl4GvtLjfrhmpvT4zXCW5Hmkjvz+FCrkFrs4PY9
	 PO6tgA56joY2w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id DF089380823D;
	Wed, 23 Dec 2026 18:11:37 +0000 (UTC)
Subject: Re: [GIT PULL] perf-tools update for v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261221232859.188683-1-namhyung@kernel.org>
References: <20261221232859.188683-1-namhyung@kernel.org>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261221232859.188683-1-namhyung@kernel.org>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/perf/perf-tools.git tags/perf-tools-for-v7.5-2026-12-21
X-PR-Tracked-Commit-Id: 58208ad9ac223d528fb595e3136d9ad65a128569
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: c4a6ad67fcaf6744b69c18b4019d6e1a7a385308
Message-Id: <179804949649.1843238.6140873455501931166.pr-tracker-bot@kernel.org>
Date: Wed, 23 Dec 2026 18:11:36 +0000
To: Namhyung Kim <namhyung@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, Ian Rogers <irogers@google.com>, James Clark <james.clark@linaro.org>, Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@kernel.org>, LKML <linux-kernel@vger.kernel.org>, linux-perf-users@vger.kernel.org
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Mon, 21 Dec 2026 15:28:58 -0800:

> git://git.kernel.org/pub/scm/linux/kernel/git/perf/perf-tools.git tags/perf-tools-for-v7.5-2026-12-21

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/c4a6ad67fcaf6744b69c18b4019d6e1a7a385308

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
