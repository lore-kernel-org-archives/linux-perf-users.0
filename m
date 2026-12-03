Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796297978;
	b=jmaEB2EIsrstx8BsUSgIm2OFkWhC1HoOw4ZGtOXA2cgs2nq6kMoKM6IjOi5kLiKKAluR
	 t+0Gh+MxpGL4OQEFvN5pddYDHiLWIiS5MwbuEre/vcekRdu6ZDUbKO0Z6SOTu0U6ZFBX5
	 3pGBelmm/Hzs4uJyo+C4/DiOZaYtrQAUBt0hSu6mSBH/9P+WrQa5PBgrf7/1yRXn4GIDy
	 gHLRrnoe/4Ml44SMqPT0lLpCvuIFiYZkE4/miLcmY7QDzGlmJ48RTTtlUwLFJoO7DkahN
	 41e0W8hpIF2iHdzpzcIm3QqPZQvaZ+PzFqVUX2w35cyrn3hM6EOtAQzWO45Ie3+tAiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297978;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-MBO-RS-META:X-MBO-RS-ID;
	bh=Tmb2Bvwmum4uruhT8hXVBg69EH/0+1XqZK/+agJF4Tc=;
	b=fHbaiTSQqGj58+RwzXaveW03R7e/UaxIK9YID6hLuDFVH5LxeKRoZMP7/jFydjsyckRI
	 vGbgxHkkLzkVoboAu8H46jixjaTDrkGgq5OUsfHm/P5JxXJbM7RuqFQqwp6Od7TLbYpvR
	 pgGCeMwcBFRcSmi/e/4ffkrUzW+ELUyOf87nXPBX+eClsM9WV0ejPdvcT5zFwfOgjHkgd
	 zyx38hZOB0kCDE3Yp4XCVdKr+OfDqqKrKPRfY8iKYySu47gAoCDbIUdAIyZGE8KZr7HLc
	 3eADEXX0gHM4l6VN85vigJOAf4NO/L1Ll4qbvBMdjOiCd9VYQV0bOu2RcObgWjgx3gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b="D8taJFe/";
	arc=none smtp.remote-ip=80.241.56.171
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8107606A68F;
	Thu,  3 Dec 2026 11:39:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8107606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=D8taJFe/
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jgCMq23v7zMlmg;
	Thu, 03 Dec 2026 12:39:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796297975;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Tmb2Bvwmum4uruhT8hXVBg69EH/0+1XqZK/+agJF4Tc=;
	b=D8taJFe/7FSnQ5+rwVjeSrierfjBfTepZF8iF6gflySZAx90DpRc25DVVpLuqlqxIFMz/G
	itLVlfpcc3uaJlwWxjueGcz+4kEAQ6Qb1KHCh9o9je5SlXgxkDtrjyl5Wv8is+aSa11Zsw
	AnY1zO6IrUigAzy8DMJvJnAP351h1cTvQL9Fgtae9cqMKR5g9trE70mBS5Oy2Rg0heU8w0
	gSuaBOKiAxNq94VQauzTGAOMm/fY5qFrh4hnUCv9Wku9KvB5O2irMjxKMOwZ5mSFSpjGKw
	I9jukF8zcvrf+arzbPHtpgTxepgUECtHRypN1nf5roQRRaqwZSXHpa9yMhHr4w==
From: Oancea Catalin <john3@mailbox.org>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
Cc: Kan Liang <kan.liang@linux.intel.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ravi Bangoria <ravi.bangoria@amd.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>
Subject: [PATCH v4 4/4] perf/x86/intel: Handle overflows of counters stopped by a throttle
Date: Thu,  3 Dec 2026 13:39:22 +0200
Message-ID: <20261203113922.77972-5-john3@mailbox.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203113922.77972-1-john3@mailbox.org>
References: <20261203113922.77972-1-john3@mailbox.org>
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
X-MBO-RS-META: qhy1tmzoatwz9qbprr5sxcwpjadx8pb4
X-MBO-RS-ID: bfc43b3570ce6e9ce7f

handle_pmi_common() tests cpuc->active_mask while it walks the status
bits. When perf_event_overflow() throttles a group, in the loop or in
the PEBS drain before it, the other events of the group are stopped
and the loop skips them, also when they have overflowed in the same
PMI.

The status bit of such a counter is acked, but its period is not set
up again, and the counter is restarted as it is when the group is
unthrottled. The event then delivers no samples until it is scheduled
in again. Two identical events in one group, on a Core i7-14700T:

  $ perf record -c 20000 -e '{cpu_core/cycles/u,cpu_core/cycles/u}' \
        -- taskset -c 4 ./spin

  cpu_core/cycles/u  389471 samples
  cpu_core/cycles/u  333850 samples

Take a copy of active_mask on entry, before the PEBS drain, and walk
the counters which were active then, as in the AMD and the generic
handler.

With the change both events deliver 317204 samples.

An AI coding assistant (Claude Code) was used in the analysis and in
writing the patch.

Fixes: 9734e25fbf5a ("perf: Fix the throttle logic for a group")
Signed-off-by: Oancea Catalin <john3@mailbox.org>
Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
Cc: stable@vger.kernel.org # needs adjustments for <= 7.1
---
./spin is a loop in user space. Debug prints in the handler (not part
of this patch) show what happens to a skipped counter without the
change: it is started again without a reload at every unthrottle and
only gets a new period when the event is scheduled in again, up to 0.9
seconds later.

The PEBS case: group of cycles (period 20000) and a PEBS instructions
event which interrupts for every record. The PEBS drain throttles the
group and the cycles event's pending overflow is skipped. It delivered
11370 to 22454 samples per second without the change and 25449 to
26074 with it, which is what its counter says.

On the Fixes: tag: the skip needs the group stop which 9734e25fbf5a
added. The sample numbers were not better before it, though. On its
parent the sibling delivers about 2000 samples per second in the same
test, as far as I can read because a throttled sibling was only
unthrottled when it was scheduled in.

On stable: 7.2 and later take the series as it is. In 6.18.y the first
hunk of this patch has a different context line. I ran the series with
that one change on 6.18.66 on the same machine (same tests, same
result) and will send the backport once this is in mainline.

 arch/x86/events/intel/core.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/arch/x86/events/intel/core.c b/arch/x86/events/intel/core.c
index 88a60d3e4eeb..ea109b262a21 100644
--- a/arch/x86/events/intel/core.c
+++ b/arch/x86/events/intel/core.c
@@ -3821,11 +3821,20 @@ static int handle_pmi_common(struct pt_regs *regs, u64 status)
 {
 	struct perf_sample_data data;
 	struct cpu_hw_events *cpuc = this_cpu_ptr(&cpu_hw_events);
+	DECLARE_BITMAP(active, X86_PMC_IDX_MAX);
 	int bit;
 	int handled = 0;
 
 	inc_perf_irq_stat();
 
+	/*
+	 * perf_event_overflow() can throttle and thereby stop the whole group,
+	 * from the PEBS drain as well as from the loop below. Remember which
+	 * counters are active now, so that a pending overflow of a sibling
+	 * stopped that way is still handled.
+	 */
+	bitmap_copy(active, cpuc->active_mask, X86_PMC_IDX_MAX);
+
 	/*
 	 * Ignore a range of extra bits in status that do not indicate
 	 * overflow by themselves.
@@ -3936,7 +3945,7 @@ static int handle_pmi_common(struct pt_regs *regs, u64 status)
 
 		handled++;
 
-		if (!test_bit(bit, cpuc->active_mask))
+		if (!test_bit(bit, active))
 			continue;
 		/* Event may have already been cleared: */
 		if (!event)
-- 
2.56.1

