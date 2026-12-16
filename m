Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442882;
	b=3czTChmX7al1Zy9ZpVZM3GsFmUh3CeDkJDVawokPLEpsQL4d8pgkZ7UX02LX3q7tf94b
	 TTIbtyywa91tf/aYpVV6BfOg7giWaYOGzMmnDGOTKoKQSM7GF4ggMpWoCYdgwOOE1bI/m
	 LDmUP12AMiGrafcjyt4kmnACgR4YRBaollN/LSYYuO1qYV7UYjiKmqqk4vuMVli+6mwOM
	 x6hhFtj8iSSLtXMVQUoRX8yywEtoN1hy1XwHvHzvcHIEkSyzIKZ+wDf9IwGbBo1BymRNQ
	 9S5cqDuafbZPom5j9zRvkiqS0pYBW18GIBLOyojY6yrNIDbqPYl8DNvZs3MGCyb27xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442882;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=wS64KYAvg46oZXmUFq/pXa+2Le+8Kzt6pSumWKQkprY=;
	b=5Ih8l8WWauH/tjVT73Nm9h9uQu2mds5FCvCTieaAkoBsWGwuI3BIqTrQiOBt8rOURy21
	 zDcvvN1qQ2zF25ey12kWTMgiT1loaUw46AZRIRLL7u+fQGHhyzADwwpjogojFVuP0ot9M
	 /Rpn62CfJFiYfLMwmwt6nue5Vwr1xRAcXWLQ1g/eRdJjpTjqFP4VB3bhvWEu77VnrbRcv
	 7MKUecv2G5oNnnPkBWYQnyeGWS4+0Ix8qXwW6kxPgWqsIZCo6N3Fra2vwewpgjWn63ygK
	 wTUWXfIqPiswGF+XB25Gz8Kbuhd/xcHAcKbiuu2ScRFe1FBL8IHibjMC9hFrM+QPwbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DBCXqLbs;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C4D5606A31D;
	Wed, 16 Dec 2026 17:41:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C4D5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DBCXqLbs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797442882; x=1828978882;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=wS64KYAvg46oZXmUFq/pXa+2Le+8Kzt6pSumWKQkprY=;
  b=DBCXqLbsT8CM/cvslkJpz9giKs/K76QsJv8TPP3+0H6hk6CqWgFH8sqf
   mLovFLl6zhXY3J2b6lbajt42BP8CJRNX7NRw0BC6lexil38kpembmkrAq
   pkLl9BMDJTEgBPcr+dN1iS+zYVxnHKFYmzGZSGKfNgNJm2hZR1JJrXcTb
   dn9SgS3YsrW42qVU+nNB/YRiUNSyAar6BiwN3w8+w3ZJ5GMcmz6dK1gD5
   Zkkk7FnkWNwSRLhn69sf+HjKKAuOhv40th8PLEoqVx/PwxosHy87tBiVs
   sz6w1R4gosgj4UemTQGDDbRy7Yzff97+KZlWV2MD8BlBxVuezfEzWTX+N
   g==;
X-CSE-ConnectionGUID: k/VxLtBMRvuDgZ3PZBQE2g==
X-CSE-MsgGUID: ZiBmRGIFQcenLDxAura81w==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6551237"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6551237"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:41:21 -0800
X-CSE-ConnectionGUID: ZqYA5Xz+SDuovlcm+xkADw==
X-CSE-MsgGUID: 6U9IfLtITHKJb27qE4xM/g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17517244"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO ahunter6-desk) ([10.245.244.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:41:15 -0800
From: Adrian Hunter <adrian.hunter@intel.com>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	James Clark <james.clark@linaro.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Julian Vetter <julian.vetter@vates.tech>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	"Steven Rostedt (Google)" <rostedt@goodmis.org>,
	"Vineeth Pillai (Google)" <vineeth@bitbyteword.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Andi Kleen <ak@linux.intel.com>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org,
	driver-core@lists.linux.dev
Subject: [PATCH V2 09/14] perf/x86/intel/pt: Fix AUX sample NMI racing with event start and stop
Date: Wed, 16 Dec 2026 19:39:53 +0200
Message-ID: <20261216173958.102826-10-adrian.hunter@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216173958.102826-1-adrian.hunter@intel.com>
References: <20261216173958.102826-1-adrian.hunter@intel.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park, 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606 - 4, Domiciled in Helsinki
Content-Transfer-Encoding: 8bit

To take an AUX sample, pt_event_snapshot_aux() reads the output MSRs
(RTIT_OUTPUT_BASE and RTIT_OUTPUT_MASK_PTRS), and updates the buffer's
position (buf->cur, buf->cur_idx and buf->output_off), the cached MSR
values and data_size.  pt_event_start() and pt_event_stop() use the same
state.

A hardware sampling event's overflow is an NMI, so an AUX sample can be
taken in the middle of either function.  That goes wrong in 2 cases.

Case 1: pt_event_start() while the output MSRs point to a freed buffer

After an AUX munmap, perf_mmap_close() stops the event and frees its
ToPA tables and data pages, but the event stays scheduled in, and the
output MSRs still point to them.  If the AUX area is mapped again and
perf_event_stop() then restarts the event (address filter update, or
exec or mmap with file filters), the sampling event keeps counting
during pt_event_start():

  pt_event_start()
    perf_aux_output_begin()
    pt_buffer_reset_offsets()    position is in the new buffer
    <NMI>
      pt_event_snapshot_aux()
        pt_read_offset()         position is in the freed buffer
        pt_update_head()         reads the freed ToPA table
    </NMI>
    pt_config_buffer()           position matches the MSRs: no write
    pt_config()                  tracing starts

Trace is then written to the freed pages, or to wherever a reused page
now points.

Case 2: pt_event_stop() with PERF_EF_UPDATE in snapshot mode

  pt_event_stop()
    pt_update_head()
    local_xchg(&buf->data_size, ...)    data_size is the buffer size
    <NMI>
      pt_event_snapshot_aux()
        pt_update_head()                data_size is the trace position
    </NMI>
    local_xchg(&buf->data_size, 0)      size for perf_aux_output_end()

PERF_RECORD_AUX then reports the trace position instead of the buffer
size, or is not emitted at all if the position is 0.

In both cases, the sampling event has to overflow inside
pt_event_start() or pt_event_stop(), so it has to count in kernel mode,
which needs perf_event_paranoid <= 1 or CAP_PERFMON.

Add a per-CPU snapshot_allowed flag, like pause_allowed and
resume_allowed.  Unless it is set, pt_event_snapshot_aux() fills the
sample with zeroes, which decode as PAD packets.  pt_event_start() clears
the flag before perf_aux_output_begin() and sets it only after
pt_config_buffer().  pt_event_stop() clears it before reading the MSRs to
end the transaction.

The following need no change:

 - intel_pt_interrupt(): an AUX sample cannot interrupt it, because both
   run in the same NMI.  If it fails to open a new transaction,
   pt_event_start() clears the flag before the next one.

 - A stop without PERF_EF_UPDATE in snapshot mode, as for a throttle: it
   leaves the transaction open and the flag set, so the overflow that
   caused the throttle still gets its AUX sample.

Fixes: 25e8920b301c ("perf/x86/intel/pt: Add sampling support")
Signed-off-by: Adrian Hunter <adrian.hunter@intel.com>
Cc: stable@vger.kernel.org
---
 arch/x86/events/intel/pt.c | 26 ++++++++++++++++++++++++++
 arch/x86/events/intel/pt.h |  2 ++
 2 files changed, 28 insertions(+)

diff --git a/arch/x86/events/intel/pt.c b/arch/x86/events/intel/pt.c
index ca7d88308dd7..6db104fdd888 100644
--- a/arch/x86/events/intel/pt.c
+++ b/arch/x86/events/intel/pt.c
@@ -1685,6 +1685,14 @@ static void pt_event_start(struct perf_event *event, int mode)
 		return;
 	}
 
+	/*
+	 * Until pt_config_buffer(), the output MSRs may still point to a
+	 * previous, possibly freed, buffer, so pt_event_snapshot_aux() must not
+	 * read them.
+	 */
+	WRITE_ONCE(pt->snapshot_allowed, 0);
+	barrier();
+
 	buf = perf_aux_output_begin(&pt->handle, event);
 	if (!buf)
 		goto fail_stop;
@@ -1698,6 +1706,9 @@ static void pt_event_start(struct perf_event *event, int mode)
 	hwc->state &= ~(PERF_HES_STOPPED | PERF_HES_UPTODATE);
 
 	pt_config_buffer(buf);
+	/* The output MSRs now point to this buffer */
+	barrier();
+	WRITE_ONCE(pt->snapshot_allowed, 1);
 	pt_config(event);
 
 	return;
@@ -1766,6 +1777,13 @@ static void pt_event_stop(struct perf_event *event, int mode)
 		if (WARN_ON_ONCE(pt->handle.event != event))
 			return;
 
+		/*
+		 * Stop pt_event_snapshot_aux() from updating data_size while
+		 * data_size is used to end the transaction.
+		 */
+		WRITE_ONCE(pt->snapshot_allowed, 0);
+		barrier();
+
 		pt_read_offset(buf);
 
 		pt_handle_status(pt);
@@ -1822,6 +1840,14 @@ static long pt_event_snapshot_aux(struct perf_event *event,
 	if (!buf->snapshot)
 		return pt_output_zeroes(handle, size);
 
+	/*
+	 * This may be an NMI that has interrupted pt_event_start() or
+	 * pt_event_stop() at a point where the output MSRs must not be read,
+	 * or data_size updated.
+	 */
+	if (!READ_ONCE(pt->snapshot_allowed))
+		return pt_output_zeroes(handle, size);
+
 	/* Prevent pause/resume from attempting to start/stop tracing */
 	WRITE_ONCE(pt->pause_allowed, 0);
 	WRITE_ONCE(pt->resume_allowed, 0);
diff --git a/arch/x86/events/intel/pt.h b/arch/x86/events/intel/pt.h
index 135a03a21206..0b4a4eb78e4b 100644
--- a/arch/x86/events/intel/pt.h
+++ b/arch/x86/events/intel/pt.h
@@ -116,6 +116,7 @@ struct pt_filters {
  * @vmx_on:		1 if VMX is ON on this cpu
  * @pause_allowed:	PERF_EF_PAUSE is allowed to stop tracing
  * @resume_allowed:	PERF_EF_RESUME is allowed to start tracing
+ * @snapshot_allowed:	pt_event_snapshot_aux() is allowed to read the trace
  * @output_base:	cached RTIT_OUTPUT_BASE MSR value
  * @output_mask:	cached RTIT_OUTPUT_MASK MSR value
  */
@@ -126,6 +127,7 @@ struct pt {
 	int			vmx_on;
 	int			pause_allowed;
 	int			resume_allowed;
+	int			snapshot_allowed;
 	u64			output_base;
 	u64			output_mask;
 };
-- 
2.53.0

