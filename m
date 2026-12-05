Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796477561;
	b=mPJOuYj3umV+g9Z8yp4Myxg4Cifhcr53dsA4QXeNDkq0scMaL1LZwfc+kSXKU2yaK0vj
	 qNaA3paMe7jRqfXu52QG8SC5oyrABlrcmmuzbBPnXTronS3FyhepvP9nWlDUAW41o3/Ao
	 B5qOZ6ycFuMXaC8ttktdswy4BhwvmyEO7kvlV9pFIxZmooqWCld7XadNlxwfY6Luh4H4K
	 5QIlsR22jErGFUrp9MN8JqKxKcQ/xLbiKX+FTeefOBg1T6ZezVArFXQ0bs/WryMKvEL5+
	 cXrqO/BGheB0VpZizum4JBrS7DepYbNX01sO3kRIVl+b8axaquCsTJtGa8Agwm0SGMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796477561;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-MBO-RS-META:X-MBO-RS-ID;
	bh=CJBu6nhiWFDXQ65ANWrwsXzjp2jnreQua11fuKzeY3U=;
	b=PELilGbCjUOr7tTSwISSGS4dq/pV0teVLrNMcIV4PpIy5mOO063NoSahp/PO9LSspdvz
	 XVPZhVaL4BxyMuZL9DaEq+G+fU6e1xF7iBsQtoK9BKzSRssCpYvB8GbjLFdAoSBMpyPdV
	 GImRsrKmJtWBmkaIrDgIQXTw6wgreJyYGl/smwuf0FqWXmUcMppdVr+KEUhhzQJxAC7bY
	 LTCqfvIw4+VXl3uvDkQOD+J0b3MxSr+J0mzU80447xzBiFc/zibKohfNYrLAu0VDmTIEr
	 0pm8c1q/MQCjbx3Il+xGSlAqDUjRHCY3Q56WsCi1cOY62SANt6x50iGMLpGogumoD7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=qOzrtpQJ;
	arc=none smtp.remote-ip=80.241.56.172
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BE8F606A69D;
	Sat,  5 Dec 2026 13:32:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BE8F606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=qOzrtpQJ
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jhTnK6PDMzMltm;
	Sat, 05 Dec 2026 14:32:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796477557;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CJBu6nhiWFDXQ65ANWrwsXzjp2jnreQua11fuKzeY3U=;
	b=qOzrtpQJAQuzw3eweMkROfqWL3t4q9AWKEL8dbL07uv+cs3SdGBYrKYgpH63RHW+Cm/ju3
	SlDijDzU/ROzisBxoIsb1g/jbJpFJsc9O694tgrndaPp6b1TKu1SQAphB/S972cs1fo6R1
	XHpDY2mByFe/LXWImqEJdPGzY2FAX5C2b0AScUoH5HWTwIC/OT9Az5jX4afIbFbTRYc4Rt
	nScpkksdXerQ0zFVsbDz0XBBbzf7R8pnmu7aYisYlx59ZrQB70+WWolzm6DeCjGiL4V7JZ
	W4roL8lDFEcRJNeCJkQahN9qsBA0TUb0aF3TtLKnW3G00B4lPGcRa9k3voopbg==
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
	shicenci@gmail.com,
	Ravi Bangoria <ravi.bangoria@amd.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>
Subject: [PATCH v5 5/8] perf/x86/intel: Handle overflows of counters stopped by a throttle
Date: Sat,  5 Dec 2026 15:32:18 +0200
Message-ID: <20261205133221.3294-6-john3@mailbox.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205133221.3294-1-john3@mailbox.org>
References: <20261205133221.3294-1-john3@mailbox.org>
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
X-MBO-RS-META: wuqdat8sgbbnn3od7aeuani83jixrcky
X-MBO-RS-ID: 203f9336472209fadc8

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
hunk of this patch has a different context line. I ran v4 with that
one change on 6.18.66 on the same machine (same tests, same result)
and v5 in a KVM guest on the AMD machine, and will send the backport
once this is in mainline.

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

