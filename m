Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821007;
	b=MQ+us2kUdWbeC7A5uAq5e2kApFrkUMbvizn2iqyurEd1eUI52k1IrMx4lRt5QDgPnw+i
	 S6M5KPEKMKTlH4EI+MoflYzl4YnRnxQyRBBxMkHQkQbDXgl5i396tXV2qZRx8GICAEDaV
	 sM2hKpfVoz+YNCIxGfpdxOmp7WkxraH+j6lq5SJbbCHT9WaWvYmj6e0VZsQkTiMetRGv6
	 tlyqoP2ZPKA3zUUEfbd3snvKu8etSunLTXIuECEeKyLnGCEVXfsStoZ/IVnz0dukEKGsF
	 20F3qaWB3Y+1wpnzXwI0m4L5K0Y5ZdpKqo8uQeusYibnnzpL9s/1uIVWkqNMuNlkk2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821007;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=EA+0tz2xjD8ij9ygTKXCbW22sOGFcTcntCBl67yHHQs=;
	b=GM+Dv+zTEEOEJ0TOeLV+GwrSlZDl/H5r5GuqRhAJ804EUluFfM+RUl+o/0toL7Fzxxjp
	 g6ccrQqjdC7UvEHoFsQ3d3wt7pbp9EebityX1FFp5rlNqs73bkt/no0+A4KD3IClt7zmd
	 IfklNKfj7lzK9dFPXxHlCo2Q+HwNZ5Qdf11K4aDQxSA4WtZobQqVwYJmk5bQMxViJat1/
	 R5jQWvfk0+hPyd7RdSN3K9K2Mm9ZeuTho+W5gmWxsm2kJKN5Rx1LBRdY9nGZBHn51Ej/p
	 jJBqCGUdZmLBk3QKI0aPMRhv7QKJSXEzW8r8umIxhQC9UqVJ7zbEc8+khJy74H4DkKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=pn9CozUA;
	arc=none smtp.remote-ip=203.205.221.233
Received: from out203-205-221-233.mail.qq.com (out203-205-221-233.mail.qq.com [203.205.221.233])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE9DC606A31D;
	Wed,  9 Dec 2026 12:56:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE9DC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=pn9CozUA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796820998; bh=EA+0tz2xjD8ij9ygTKXCbW22sOGFcTcntCBl67yHHQs=;
	h=From:To:Cc:Subject:Date;
	b=pn9CozUApvWziBhfa1q4kRyXYr8FGag3zV8qZ+gAdTt9tbEXqGnYpmLP4g6vm07HT
	 AktValobVLcfSvEPITjNGJtvQa6LT4ctJkxSaayCVyczvbC63XcLAUmTJsXU0+aB+f
	 Qh8N3/Y+GOPKlLXWxm6Mf5Z/gFFvZRoPnyd8FIxk=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id E1DB1CF3; Wed, 09 Dec 2026 20:56:29 +0800
X-QQ-mid: xmsmtpt1796820989tl3lq8iki
Message-ID: <tencent_40A131780634A296AB532F77305DD80A5B07@qq.com>
X-QQ-XMAILINFO: NWF3QYsHuOGNQ3b8fRQTT2kOlf950e6maNWgRBV72ldYl8z90Kr3XNMAHlR/zs
	 A0d3JBIxNbc+F5spp0B7P0lwEH9Z0FuPz1qESwxgMijAwvEMTkvBCZ93NY0MN5dgqNjP7NE62/GV
	 2mBmZ6H+5esW4xfinN71ULUT10NuET2akvjs/JP4JG5OHG4qLn0gE7VZg3re8pkYHK9gd1UJ/UID
	 DwwvjzcdejcH6wpxeAR301uQLE33Ah8oADoiuCeSJpP9cYtLuRHW503GqAxuTxHi2wppTtTAoFjU
	 IguLCw3ZbAEFMoc5BqTOGvM54eey2eWCD/O/3r40UPw9/3u7zHeg0yHCc/ps+dc5H+hJIRY/Gdmt
	 pMOdORYEqvNxPE3Q3yO39AQM/3une53Np0Pw0jijcoX0kCUZw7MLXC2oPWIru5rlRpmhov/FLh6i
	 FCS3Qou7LhkGdC3MTVKeqT9Wmj/2zrNX8/4TIXNhJ88rrWomtskjRC+o96TuWt6jnJKYW9UkB5r1
	 FrUZOG+MpOwA6e2k8zIqsRJa+XZdqMnWT4eKZ1DRpC0CnMxozS9Efb/vP2vlOAhD//fyiZZfil7C
	 JvCliyc0MyHOelteJN6Imcah/DLVB/2oLqiXnjLsroeltXai5B6Sovs0sIyMqmaNb/1LvxpX0oqD
	 GHtdISNVJ6xy3Wu1gZI53XUEVGHBRBKSb+5M6ddCslSd+EIpcS6TTTgqnZPHQQs0iz6eJinvjku4
	 nEeqo5eRl2na29GcYX+JD3TueFfOdgCdMZvRU8sOw8mPHCnNyTs8fr9v9C+vFR3cbPwGilMH5n9T
	 npWczr6bpd4/LTMopQMDzQM8e8Y73Q5371uzLYjdwxoNTIA6GsESYJGnXE37n8PLX7WrbX04ub+Q
	 wfyOg8JW1qmymwzLF9tD8/It6Ic2i9D+kCGvRgKaVo1cuBcy54r3G72SNpgX8KnlHbXaSf8PFifW
	 8bQ5FwMLDX13M8uhOAFLLVgB4UdIAXsC2DpjJ3WXq/Krt5YQxC79qYjYis1suMUkBpPjZwSO/WQ5
	 kbZp3ihfqXwEW2HpeAF1dzk1cyOlcDC0IOiBxu5FFDXgTS+4CwsijNQs/FFujHWtA5blk1Oa9RMT
	 5aLGgXsuC+96LtdA7j7kdO/gT2yM7bTN/saknV6j143Ij5UW0=
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Jingyi Sun <1045704958@qq.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>,
	stable@vger.kernel.org
Subject: [PATCH] perf/core: avoid 32-bit truncation of pgoff_start in perf_mmap_aux()
Date: Wed,  9 Dec 2026 20:56:28 +0800
X-OQ-MSGID: <20261209125628.459-1-1045704958@qq.com>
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

In perf_mmap_aux(), `pgoff_start` is a pgoff_t (32-bit unsigned long on
32-bit architectures), while `aux_offset` is a 64-bit u64 read from
rb->user_page->aux_offset:

    if (aux_offset != pgoff_start << PAGE_SHIFT)
        return -EINVAL;

On 32-bit kernels, mmap2() accepts a 32-bit page offset (up to 16 TiB
with 4 KiB pages), so `pgoff_start << PAGE_SHIFT` truncates the upper
PAGE_SHIFT bits before promoting to u64. As a result:

1. A valid AUX mapping with aux_offset >= 4 GiB matching vma->vm_pgoff
   is falsely rejected with -EINVAL.
2. A mismatched mapping whose vma->vm_pgoff has non-zero upper bits
   (e.g., pgoff_start = 0x100002 with aux_offset = 0x2000) wraps to
   0x2000 and bypasses the offset check.

Observed on QEMU ARM32 (multi_v7) with vma->vm_pgoff = 0x100002:
perf_mmap_aux() returned -EINVAL for aux_offset = 0x100002000 and
returned 0 for mismatched aux_offset = 0x2000. With the u64 cast,
ARM32 returns 0 and -EINVAL respectively, matching ARM64.

Cast `pgoff_start` to u64 before shifting by PAGE_SHIFT.

Fixes: 45bfb2e50471 ("perf: Add AUX area to ring buffer for raw data streams")
Cc: stable@vger.kernel.org
Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
 kernel/events/core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index e870f12c3ad8..39a79d1ce919 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -7410,7 +7410,7 @@ static int perf_mmap_aux(struct vm_area_struct *vma, struct perf_event *event,
 	if (aux_offset < perf_data_size(rb) + PAGE_SIZE)
 		return -EINVAL;
 
-	if (aux_offset != pgoff_start << PAGE_SHIFT)
+	if (aux_offset != (u64)pgoff_start << PAGE_SHIFT)
 		return -EINVAL;
 
 	/* already mapped with a different offset */
-- 
2.43.0

