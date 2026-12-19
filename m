Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797641832;
	b=IMKkLNNLqKAwzwtKUB1tYrpmTaRNz3Ys+mAl+BCVO3mRlEBHwOZPYlRvmeoIT6Rb3AMV
	 fne0MbFsXZFNwHKYpUj4ssdKTGgUdrtRpLwQDEfMdRSO+PqEIFYnLgHQpauNA19ErATXV
	 2MxEvU58heQ+o8tSjctatilMHFBqq/vo0Cnxkjwrt5qp6T8IGo/yd7WgdhOiUujXeTn+J
	 fF5hshgRIZi4WMAnnkp/OLPlYhXtP2fI6UgxgWTFhzFUsvRoADRqsZyYdRtfjvtDsxsRF
	 ZDI+UHKFNVki0UuYAYE8F69vZCS/o8Ly32oAWlXiXVcg/mLOZ6j17bx1v3lsUu6qmAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797641832;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=z5zfSbI12mrfZ35RSoeaa3NJ7FVSiEk7pahTAVJakcs=;
	b=zf9mu0IaGQlitbx0g+FBi9gdCHWsO8dOMMBs+L8Wu/0ZElL7AprQ3yH012HI/+90rYQN
	 QGLIXvTSQmedyLNC/un43WO1BRgeECzmTVJLSOpw8XI3x0H50A1GqDSfjbN29qpQrVzNm
	 uDNGXICbOn6mbBzAah8My4a3lDjO7a8KiFGkG7hRuXQ4tKnj9tZELsxPvMZnc6FxA0h3q
	 gYYl4ZzASJazHJcdjxsq7pERI370/EyqfO79gim9Gw38eG1HQXa1XvwAWvOKEXlTftg4z
	 sA2kGUCYYBkgxbsPP7H7RxyIvBCPqzI2qaJ0T6IkPx3BnMCMfhwj/XhnjlQ9/dL7zIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c0q4JWOG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B09B606A32D;
	Sat, 19 Dec 2026 00:57:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c0q4JWOG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DCA91F000D9;
	Sat, 19 Dec 2026 00:57:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797641832;
	bh=z5zfSbI12mrfZ35RSoeaa3NJ7FVSiEk7pahTAVJakcs=;
	h=From:To:Cc:Subject:Date;
	b=c0q4JWOG1vadGDPmKlT5HOjpxsAMT6HL9w7ig/eVH6d+n20PXo/XG4/XF6P5UfyEo
	 TlHIYvMEwNZesjTNFklLLtWx9rIX7SUESLuR0iR7lc2K8vBBgBAVQf/f/X1dBqWZ7E
	 ocNKAVZqjepWXjiHLAht3h0pQzq7DNqnhnRQeNqDo4WIPLOpamMY199B40PBqk5Oj8
	 /oyTilZH/UYCS7/QQgnUzb5YdKIB9hszhNJmHtoIConPMfEdAGv7Z4p6jhrV9CNJ0D
	 ZniU74CPqwgNkfnLoxJySOE/LJ7gr3EE/NMgADwFjJsvghyEu15fK4NG7VU8u+x9B3
	 EXYq5Jwsp/NCg==
From: Arnaldo Carvalho de Melo <acme@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Ingo Molnar <mingo@kernel.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	Jiri Olsa <jolsa@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Clark Williams <williams@redhat.com>,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	Arnaldo Carvalho de Melo <acme@redhat.com>
Subject: [GIT PULL 0/2] perf tools fixes for v7.4: 2nd batch
Date: Fri, 18 Dec 2026 21:57:01 -0300
Message-ID: <20261219005701.21443-1-acme@kernel.org>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Linus,

	Please consider applying,

Best regards,

- Arnaldo

The following changes since commit 9e74372f2d5d53703018ea93805f0f3315399193:

  Merge tag 'fsverity-fix-for-linus' of git://git.kernel.org/pub/scm/fs/fsverity/linux (2026-12-15 08:13:42 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/perf/perf-tools.git tags/perf-tools-fixes-for-v7.4-2-2026-12-18

for you to fetch changes up to 545d727dd1579814da5539be83c1c7009815393a:

  perf build: Do not use the mypy cache (2026-12-15 13:40:10 -0300)

----------------------------------------------------------------
perf tools fixes for v7.4: 2nd batch

- perf build: disable the mypy cache during type checks to avoid parallel
  build failures from cache contention.

- Sync the tools/ copy of cpufeatures.h with the kernel sources.

Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>

----------------------------------------------------------------
Arnaldo Carvalho de Melo (1):
      tools arch x86: Sync the cpufeatures.h copy with the kernel sources

Sasha Levin (1):
      perf build: Do not use the mypy cache

 tools/arch/x86/include/asm/cpufeatures.h | 1 +
 tools/perf/Makefile.perf                 | 8 +++++++-
 2 files changed, 8 insertions(+), 1 deletion(-)
