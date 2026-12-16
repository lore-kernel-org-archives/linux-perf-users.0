Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442861;
	b=mP/Z3omX9tFScJy2+YI9noGkGvuLQ+a3JwTYHkglRnOMCuDSDv7pxxBMxWStbasRpPHP
	 O9chr/l3V+0EzX56HP4gz1PS4DfZXAH24TKU4QalCb2mz0va9ZKiR9OtHL9Sbi+7jbUhQ
	 UkZOgVQdqwPKLhUb808H2UmzGYRk0SjTALyTUMlA4f+nGmc2JT/NOezJvbEmsJv/3Pny7
	 j864aOgy2kHhNUnbk5LTdjdrx1Du4DhWsQ4WBnjMrCNqfU5s3irSwt8VnMC5xiV4G2B7z
	 wuUq578VW6KtlxoPaSABMCeRc7DMYZKWO7Chywz7lbxbCvti8ixXeDg2Zl+vW/P4X4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442861;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=bdq3RiqEhFNfYMZF9rhI6uxeND8cneaW4g/TxdSUBbQ=;
	b=ZEuuaank3kSdzIdiJsVtqWd4yBUFggt+3ell06S25ZTpbpYA1J+JnT917hDnwpsOUmAx
	 q4I5nSympUwS2gSn8u0aSVZlbzMMVm1JUHgm3EAz+jIsFM1l/qzTeHJZFBPwUQTG3e8DY
	 r+Jt3Owdkg7XNRgMA1kAA71zTLiwjvExqS0eUmpWWO1uudNK5g3gU1pL1HtJgoV4JTrK2
	 fH8Tg2gRqE4Q+VzRnRPCQzjlGb5XANZiBCRZ8rMK0EK3ayhvLQTVwaXA8xuZnPmkBE6LK
	 9tHAACxKgkSKVjMttXibZZiuFiszGVtZhBUxQ29ColybYDQMfHtBQdkrJvTKTxTEnDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dTcG6CVo;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A84F9606A326;
	Wed, 16 Dec 2026 17:41:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A84F9606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dTcG6CVo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797442861; x=1828978861;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=bdq3RiqEhFNfYMZF9rhI6uxeND8cneaW4g/TxdSUBbQ=;
  b=dTcG6CVo1GviQfsYYYtV8hrFcAF5Y52/TYvDFOeM2szN8ckT0eNSERDA
   y8A2kPf/UaP2O4kVC0J5DPv2dIG/UIn7j30EX2VmPbqwFKMKmx0VEbmuI
   ZLvXIExB8zY4/6yyp/AxFw4Cs3q71Gjl10XldM6H9mxPRylINDS9QT4io
   DnKvWy3vyXXRoeWli7SBcnSIs6ZAEQr8oOq1e32tskRKx20oEMJmeLVlg
   neLdpsY3Nerg6+wF/Y4e5im8cZUfxlTRdGz4NtJhcdeP6Kzvh/suskCTX
   AkvPF9iBBqv3sXeH242B+ZHcvlBXt5lP6On0h+ZGJ01Kb73q/+AkjsdPf
   g==;
X-CSE-ConnectionGUID: Yv9NGOPCQ9GFWybQd6qQqg==
X-CSE-MsgGUID: YKIkRd0uSX6Uye6a8nAUzA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6551144"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6551144"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:41:00 -0800
X-CSE-ConnectionGUID: rbuokNfxQierBlrGkyQxLQ==
X-CSE-MsgGUID: podhuQAHQea0Mxea3TfRVQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17517085"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO ahunter6-desk) ([10.245.244.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:40:53 -0800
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
Subject: [PATCH V2 06/14] perf/x86/intel/pt: Fix throttle NMI racing with event start and stop
Date: Wed, 16 Dec 2026 19:39:50 +0200
Message-ID: <20261216173958.102826-7-adrian.hunter@intel.com>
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

Since commit 9734e25fbf5a ("perf: Fix the throttle logic for a group"),
throttling a group stops all of its events, so an Intel PT event in the
group is stopped by calling pt_event_stop() without PERF_EF_UPDATE.  If
the throttle is caused by a hardware event, it happens in an NMI, which
can interrupt pt_event_start() or pt_event_stop() for the same event.
Neither of them is NMI-safe.

For example, in full-trace mode, if perf_event_stop() is stopping the
event to change its address filters:

  pt_event_stop(event, PERF_EF_UPDATE)
    pt_read_offset(buf)
      NMI: a hardware event overflows and the group is throttled
        pt_event_stop(event, 0)
          perf_aux_output_end()            the AUX transaction ends
    pt_update_head(pt)
      buf = perf_get_aux(&pt->handle)      returns NULL
      buf->wrapped                         NULL pointer dereference

Depending on where the NMI lands, the result can instead be a WARN, or
a second perf_aux_output_end(), which drops the buffer references twice.

The PT PMI handler avoids the same problem by doing nothing if
handle_nmi is clear: pt_event_stop() clears handle_nmi first, and only
pt_event_start() sets it again, when it has finished.  Make a throttle
also do nothing if handle_nmi is clear.  An ignored throttle may leave
tracing on, but that is harmless.

However, pt_event_start() is not always called after pt_event_stop(),
for example if the event is already running when it is unthrottled, in
which case handle_nmi is still set.  So also clear handle_nmi at the
beginning of pt_event_start().

Fixes: 9734e25fbf5a ("perf: Fix the throttle logic for a group")
Signed-off-by: Adrian Hunter <adrian.hunter@intel.com>
Cc: stable@vger.kernel.org # c6df51779618: perf/x86/intel/pt: Factor out pt_config_enable()
Cc: stable@vger.kernel.org # 265bb4ef75fa: perf/x86/intel/pt: Use bitwise access for PERF_HES_STOPPED
Cc: stable@vger.kernel.org # 2e17bf3a469a: perf/x86/intel/pt: Fix stop/start with no update
Cc: stable@vger.kernel.org
---
 arch/x86/events/intel/pt.c | 22 ++++++++++++++++++++--
 arch/x86/events/intel/pt.h |  2 +-
 2 files changed, 21 insertions(+), 3 deletions(-)

diff --git a/arch/x86/events/intel/pt.c b/arch/x86/events/intel/pt.c
index a2386f62fabc..9ec21b4cf2c3 100644
--- a/arch/x86/events/intel/pt.c
+++ b/arch/x86/events/intel/pt.c
@@ -1670,11 +1670,21 @@ static void pt_event_start(struct perf_event *event, int mode)
 		return;
 	}
 
+	/*
+	 * Starting the event is not NMI-safe, so clear handle_nmi to make a
+	 * PMI or a throttle do nothing until pt_config_enable(). handle_nmi
+	 * is not always clear at this point, for example if the event is
+	 * already running.
+	 */
+	WRITE_ONCE(pt->handle_nmi, 0);
+	barrier();
+
 	/*
 	 * Re-start subsequent to a call to pt_event_stop() without the
 	 * PERF_EF_UPDATE flag. Absence of PERF_HES_UPTODATE indicates that
-	 * perf_aux_output_begin() has already been called. This path can
-	 * come about only in snapshot/overwrite mode - see pt_event_stop().
+	 * perf_aux_output_begin() has already been called. This path comes
+	 * about in snapshot/overwrite mode - see pt_event_stop() - or if the
+	 * event is running when it is unthrottled.
 	 */
 	if (!(hwc->state & PERF_HES_UPTODATE)) {
 		hwc->state &= ~PERF_HES_STOPPED;
@@ -1716,6 +1726,14 @@ static void pt_event_stop(struct perf_event *event, int mode)
 		return;
 	}
 
+	/*
+	 * Do nothing if throttling (no PERF_EF_UPDATE) and handle_nmi is clear,
+	 * because then either the event is already stopped, or this is an NMI
+	 * that has interrupted starting or stopping the event.
+	 */
+	if (!(mode & PERF_EF_UPDATE) && !READ_ONCE(pt->handle_nmi))
+		return;
+
 	/*
 	 * Protect against the PMI racing with disabling wrmsr,
 	 * see comment in intel_pt_interrupt().
diff --git a/arch/x86/events/intel/pt.h b/arch/x86/events/intel/pt.h
index 700e1a915d25..135a03a21206 100644
--- a/arch/x86/events/intel/pt.h
+++ b/arch/x86/events/intel/pt.h
@@ -112,7 +112,7 @@ struct pt_filters {
  * struct pt - per-cpu pt context
  * @handle:		perf output handle
  * @filters:		last configured filters
- * @handle_nmi:		do handle PT PMI on this cpu, there's an active event
+ * @handle_nmi:		PT PMI or throttle is safe to handle
  * @vmx_on:		1 if VMX is ON on this cpu
  * @pause_allowed:	PERF_EF_PAUSE is allowed to stop tracing
  * @resume_allowed:	PERF_EF_RESUME is allowed to start tracing
-- 
2.53.0

