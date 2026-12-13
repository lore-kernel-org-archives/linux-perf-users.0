Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.235
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797135060;
	b=EHLTod/rVXfTY4wZ6f2fjHQ1HQ9mwF6QEzuUem7zY76ePdRgdf39YBYZgq1TCdgeaCUH
	 9li4H6sNS6I4viOKfe7Ni60+3vh7G2PtzOvPtzqxueeW6i56IDMrbPRj5/oXSriYwDzca
	 Uii50Wqcx4+7J4QOHEGR8HvC2hJUrgY9PdD1KIA+cgloVxjZgYiMhRfbystIel/Jaoros
	 KKSGdhTrUtJrvJw9Xj3bV/I7yRwDxTfp8SHWqPDYvEo7NUZehwtgYtXABjkmFQGifZlcF
	 rwu12qgXXFv9AGeK0bh9+eHB3xHU8G83h4atiyChqONPQhZJ20+bjmXia3kvNsy/KZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797135060;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=/ISXf4Z2LYMdWex6DNJdQ7+OzKHjDz8lqGLC8mizvnI=;
	b=H48JyTVLYymh1ug4AQQ0pcu+XLKvOWMB9jjfJdxxdI21jrakbhGOH4+BxFeulG+wKsss
	 nC6Tgo2tiijr3UowaI8/tMLJwNjQe+hKEODiYN8tL84Iy94aWsTJZXKLcGdtbCfPik574
	 ozn0kADtUcXzLvdBNE6yoZD407xCGtPlb0JA3i9gzZpNLqOoMSh0AWwQLEznvVjegBZcu
	 4M25kgi79KNKAGdNX7NnhbmBlIPEDNVcL8zElk0drEe8jz1QmlWEEb/LVuBOwxvKkAWej
	 0xXM5dvHuVeNeWTZHVzTfd2eI5jqZowZl0sPXPbDwoIbeXze2iGPaqA4JUdKs/jv9lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=cJ8An5X1;
	arc=none smtp.remote-ip=203.205.221.235
Received: from out203-205-221-235.mail.qq.com (out203-205-221-235.mail.qq.com [203.205.221.235])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32633606A31D;
	Sun, 13 Dec 2026 04:10:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32633606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=cJ8An5X1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797135056; bh=/ISXf4Z2LYMdWex6DNJdQ7+OzKHjDz8lqGLC8mizvnI=;
	h=From:To:Cc:Subject:Date;
	b=cJ8An5X12gE0oMSsYQfrI2b5ZLcTgHbrYwKG7WvWWp0NkntfSDdQOAueXslgE3K2C
	 lWL4K26NgG9iXf8Jq2A1LF4A+Of9Ah/H/YYu3g/hNWocHWhVuKrYVkW32E8rjKqAje
	 4OXJD38U+NJ/dLBpwkA1kcZNHLjhF3KZO8xD4cOs=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id 2AF1A400; Sun, 13 Dec 2026 12:10:47 +0800
X-QQ-mid: xmsmtpt1797135047tbdd7hr2a
Message-ID: <tencent_52F81A349F969253637772DD990A31A12B07@qq.com>
X-QQ-XMAILINFO: NX3IH4pixvQAaCOl6nn02E+OENoQeqPja67ra6AhcqyqiVWT0KIJBZzAfxtL55
	 YDfu1aYrwZWBKZ+SWj7p1fZM8jLXuNTtYAa7Kkp0ArXkQ8ryGVpxfTWQkHfLbZ6rKP8ds8bUDstz
	 jNSMQWMfZbgSK7R2Fjj0zokcUNBVweLZGzHCYAk8M1SZd9AoxXD8eMsdmG6hNQKUIlWQRj12boyu
	 BNiYjAJiCh2rg+7/KaauFTiqq6Eu52RsEq+9p5T2s2jgcUZYhS8cTxd3FdwGVxi4ziOF9CeLuEGO
	 UdDAAZW7SI5Snirh5r3WIMDqqS2oPv/g6Xy8GognyAN3r7Wrv4vW9CwujCR4wSW+1v46uxha1gHE
	 +0kBgEeB6GkqHfj61vpgrajt3XNiVXAOghkI8jNi9PCIdAT30q151Xw3Qts/DfHfBFnKdv5sYudr
	 LWOgQie62/odEzk02L24vpK6EDAfHta18KaMgWe/u3rdB6YEJN17zl6pNgaVbwMisEbneVdAGD+S
	 2nDzDcXtKoPEWLWOTv0bmZCx4YYHa1e3ciJwo9VeaEr5b0lXEYp4Mxxi941ylBmuu1NTa0SAghz4
	 BHgurh9r2Ga2ykNXsGpBR43d17oCkzCPgZ2MIyXEZn5fd9iFn89UQmWG/D28c1wqqdqfOcfUMupU
	 plf3H1C1OQtIaMkDYC8/CWth3wO3sDRPvSu2SYGA9VplrCxDIHPN/xFQAtZ5kTOi/asg/B9TqvbE
	 yIdMPw4kbrkdxEGl3ZusjCj0MnaISGiFYlHanbNzE2lnZ8ZK8zwBiKuIszVF1l8A4NJeB3sTAfM3
	 5eed65Vn8VyZ1wNXDtXV/uPvVBHX9EZS0Y/kcR1MV00keC9GtLhKo9QQaAV8naAdVdgHsk6cW6Ax
	 HlKaASWaFEU49O76Uwv37Cbueo9HCahWlZ9YAGKWTW1DScyHErz7N2q0uJGciXxUg+4vnD+XExxg
	 1Rj8pzTRzEvD+UBi0/mQfwnYNbeE0BbU+T/lQh02QwQD7kL/LS5p+HfL4OedKAuPLY7hX44Ol8Xs
	 PvtbLH6tP5RNeJcdaI3vrSN+4OvNF7mq6pRRpjgEH0cVLRLrGwJxE6LpWeDL5MhwIsyLLN8M86fF
	 K07O/qaPDH2btJ/bp32xlyffimZcLRzsYLTHX/
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Jingyi Sun <1045704958@qq.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
Cc: Ben Segall <bsegall@google.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>,
	stable@vger.kernel.org
Subject: [PATCH] perf/core: avoid 32-bit overflow in perf_mux_hrtimer_interval_ipi()
Date: Sun, 13 Dec 2026 12:10:43 +0800
X-OQ-MSGID: <20261213041043.29747-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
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

In perf_mux_hrtimer_interval_ipi(), ms is typed as int and NSEC_PER_MSEC
is 1000000L.  On 32-bit architectures, NSEC_PER_MSEC * ms is evaluated in
signed 32-bit arithmetic before being passed to ns_to_ktime().

Because perf_event_mux_interval_ms_store() accepts any positive int from
sysfs, writing any value >= 2148 (~2.15 seconds) overflows signed 32-bit
long (e.g. 3000 ms becomes -1,294,967,296 ns) and installs a negative
hrtimer interval.

Store pmu->hrtimer_interval_ms in a u64 before multiplying by
NSEC_PER_MSEC, matching perf_mux_hrtimer_init() just above.

Fixes: 3bbd85b2f67a ("perf: Fix racy update of cpc->hrtimer_interval")
Cc: stable@vger.kernel.org

Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
 kernel/events/core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index e870f12c3ad8..76ed0a082b06 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -1346,7 +1346,7 @@ static int perf_mux_hrtimer_interval_ipi(void *arg)
 {
 	struct pmu *pmu = arg;
 	struct perf_cpu_pmu_context *cpc = this_cpc(pmu);
-	int ms = pmu->hrtimer_interval_ms;
+	u64 ms = pmu->hrtimer_interval_ms;
 
 	cpc->hrtimer_interval = ns_to_ktime(NSEC_PER_MSEC * ms);
 	return perf_mux_hrtimer_restart(cpc);
-- 
2.43.0

