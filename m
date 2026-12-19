Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797699125;
	b=Fc5AXmztCt+ar0hzh6eA7AmTFWZRlz85UY676AWTmiCDHjGpVqqUfTcXUvedJvOhVyfo
	 1zhU31LHM79Z61M0OZu90jP7CItVfGEzMMK6wnfUj+MQ8RZtJWxwIm2JkOQmFA5iTMnj7
	 H7HpsnXZDf2P6Ero8e5Dp/SzYvYnnTs5FQK5vQOmP91Zw7evPfwHbpdEX+AdmgoOSyVJN
	 XLScMcTSJjzLm0a46WWAu19PHYm/6ZH6ma65rF1roGs5sJNX6/Vns3ReKG1a1tBhSERI8
	 oV+LUF4bRIba/Q0WiU4I8iBzH+wX+b2aZB6p9D+fDqwshm16xdTGnNQs1zRus8tuHgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797699125;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=dYfHTa9F+gl57f/IZ7f0uI97zZmztCUwdmLJXkPh7ns=;
	b=trBWClhZlxCh7NkAE1mTj8L7pLcIwYaVYEu2FsdsDMK2WBCkfNQYz2WnkTEew189LGjh
	 nPS0u5zBwIvG7540NGQZPxGQcEXjtRDwdgJUzZh4FYp2Dg3qETK9weRuIpjfuYYbeaKKB
	 YiYtH4zwcdQ8h9ZIIr9NopyqM3++tnbuMBEdobwqqLKLz9AWVbxTetAYyfeTgZ2BqBHVc
	 Ib+8Ja+mEDlp4nYlV/AfOJgxwG6h1dF5beklqhcgxt5crYXpWeq1aXw6rSXIV6YbrrYac
	 cU/ZNhTrgeod+3B4eSxp2ZCxRRHlKJU8JwU+HZSGi0C4dasoF1Uyux+OLUdxPWVqAwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KOTTyi2L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25A3E606A338;
	Sat, 19 Dec 2026 16:52:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KOTTyi2L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2BA51F000DC;
	Sat, 19 Dec 2026 16:52:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797699125;
	bh=dYfHTa9F+gl57f/IZ7f0uI97zZmztCUwdmLJXkPh7ns=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=KOTTyi2L69Yizt9An18qAxA5CWlpcQeqzuwLz9PmHc19Fx5Z+mEMyp4eF3eYTtgZo
	 sDrw0nuvEUvv+5deF0faGL3POix/9xoTDpKPneegTe0Kwnj2Pxy43oOKcCMxNvkOAj
	 3WKhE5cwzQVJ0lyR04CcX8DDCY+RhlU7yqsgMsnp9/E2WZG0OQb1aeedG/CA74qf6d
	 zqs4evuJxrJ7ZYmzdF3C0dlY9gdKWeQdSOd9r2Yc+SuSicsar9fhoWtqbocFw69aL0
	 hIDCnU5LncAZ42thONKl/QjwNvBacDmvqn4Jkc0HZHN12lsNJpO/zWoHF7UqTvzVhj
	 gl5vupTSHqM8w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9FD439D0C2F;
	Sat, 19 Dec 2026 16:52:04 +0000 (UTC)
Subject: Re: [GIT PULL 0/2] perf tools fixes for v7.4: 2nd batch
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261219005701.21443-1-acme@kernel.org>
References: <20261219005701.21443-1-acme@kernel.org>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261219005701.21443-1-acme@kernel.org>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/perf/perf-tools.git tags/perf-tools-fixes-for-v7.4-2-2026-12-18
X-PR-Tracked-Commit-Id: 545d727dd1579814da5539be83c1c7009815393a
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: a0b77bde4c047c201c624052fefd4e99c438e206
Message-Id: <179769912363.2395638.1945006829717744050.pr-tracker-bot@kernel.org>
Date: Sat, 19 Dec 2026 16:52:03 +0000
To: Arnaldo Carvalho de Melo <acme@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Ingo Molnar <mingo@kernel.org>, Thomas Gleixner <tglx@linutronix.de>, Jiri Olsa <jolsa@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, Clark Williams <williams@redhat.com>, linux-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, Arnaldo Carvalho de Melo <acme@kernel.org>, Sasha Levin <sashal@kernel.org>, Arnaldo Carvalho de Melo <acme@redhat.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Fri, 18 Dec 2026 21:57:01 -0300:

> https://git.kernel.org/pub/scm/linux/kernel/git/perf/perf-tools.git tags/perf-tools-fixes-for-v7.4-2-2026-12-18

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/a0b77bde4c047c201c624052fefd4e99c438e206

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
