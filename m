Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797734808;
	b=MXQyzZTRHbEWEF/8O9jT/Ov/kpA4g1CXplfdqPVMgu+l1eax6W1GfhUd0P1XVr3SCA/s
	 TPDgbll8QFmDj+wGgeVIMy2UL7UZLWaQx7a6l3/0TFSx9vl3ENBcQTN63P3pfCkun2AK/
	 SSTiTAr6KVO43viMNR6aSD4CQ59Hbmq8Z2csmubGFEJ+IM5Ktgme1gi97l0k2Z+oTlph+
	 KAffn7TMRMMZy7GDBZJOPOOi2Xqp4RJFQbSaPkCTI7suKqqafZ6sSjnsQkzo3BTJtchDb
	 CtrkGw8WlqbaCbhZAZGJYSMZ8Y1JUAqIhrv7EFje4Fne93KHrBl+wlK8/rQ/x4Tt2nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797734808;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=pH/rT7GeIxFT6SB5DWRMO8RG2G3ZDjYHQ0SmdAHmhPw=;
	b=SnmiGqSmF3ydq51sOvC/QNVjt9gW6ogFEcNUe5nOXPyh+Kd8SAy5u0fbPximlUd6M73T
	 eD5qUmqYCkHfD0ro3KP5cVjjbjLW1XRKTvT6JRWfKaMq/CthLbwrtY+FBZuLxPT/BWv2B
	 Z6jdxqKUWLAgP9xKU4Y8kfJrf+VHJBWwDq7ptQW0x5zi+bnPn4xlhC7xaeJ+qXLWG/p8s
	 qD+AugjYjxoCZ9qb/bR5tPTfD8yPddH2shGmAsSXQ9NYB5tP01Y+OdEZBgfdOjeaDEnHw
	 JbaFJPyNIgfXxBt3L+uRNrdSBzuC68TwkSdTu/cC5JBk4ortGGD8dXlWcS3qsc8SZEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kD9ijvhV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DAA0606A338;
	Sun, 20 Dec 2026 02:46:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kD9ijvhV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA3961F000D9;
	Sun, 20 Dec 2026 02:46:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797734807;
	bh=pH/rT7GeIxFT6SB5DWRMO8RG2G3ZDjYHQ0SmdAHmhPw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kD9ijvhVHJPtl8Y/KqtZKDVSQjhYhsK8H9Q5gHW3gSJneu3Qqr7wio/u9E8elITbJ
	 gm04yiz0Q5chsgWNklH0ayO7i9YWZy40EXeo+YAyNyU0b1/qlmvCjfmoUgdBT32ozn
	 GhIIMkKujECC/LP7YFPswvTQK5Rf7xHkqS0OABxS2eX2cecPnovAwNRZRB9ghlNV5P
	 El+x3i01wFVjDsIm23INqLLiEwAXNhf9czoEnc97EcW+rpfTeiT3JBPjKEtZi7cpd7
	 zjLBwMwsG6Fm8/YBI0K1kNvYIYIWQ+ohYYVMXB65JBefDWgYdJR3JOj1SP4y/cwXJ+
	 uTonK0OtsQfTw==
From: Sasha Levin <sashal@kernel.org>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>,
	linux-kbuild@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	Andrew Morton <akpm@linux-foundation.org>,
	Thorsten Leemhuis <linux@leemhuis.info>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 2/9] selftests: lib.mk: Do not print the build steps with make -s
Date: Sat, 19 Dec 2026 21:46:33 -0500
Message-ID: <20261220024640.1480089-3-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220024640.1480089-1-sashal@kernel.org>
References: <20261220024640.1480089-1-sashal@kernel.org>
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

lib.mk prints a line for each program it builds, also when make runs
with -s:

  $ make -s -C tools/testing/selftests/acct
    CC       acct_syscall
    CC       taskstats_fill_stats_tgid
    CC       cgroupstats

Leave msg empty with -s, so that only warnings and errors are printed.

Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/testing/selftests/lib.mk | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/tools/testing/selftests/lib.mk b/tools/testing/selftests/lib.mk
index ddcd0b65dfb0b..1c71bc25f2347 100644
--- a/tools/testing/selftests/lib.mk
+++ b/tools/testing/selftests/lib.mk
@@ -70,7 +70,9 @@ Q =
 msg =
 else
 Q = @
+ifeq ($(findstring s,$(firstword -$(MAKEFLAGS))),)
 msg = @printf '  %-8s%s %s%s\n' "$(1)" "$(if $(2), [$(2)])" "$(notdir $(3))" "$(if $(4), $(4))";
+endif
 MAKEFLAGS += --no-print-directory
 endif
 
-- 
2.53.0

