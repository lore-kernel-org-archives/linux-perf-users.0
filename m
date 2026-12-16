Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442847;
	b=yuiuAlCalHYfvhG6r4JmrxPTmhozLm3xFkppUkoKrpKIDzjZSG1JBeGW58j4ZhW0jU0Y
	 IBoZtOoiiq7FaGFZmxF562YG6ADgZKXqgPMVg3OgykrolYMOWg7cv9L39OWtTeTqD2gxo
	 xd78MaObhJky5ifTKqLHPRj0ib23Vh2jSS9nU6HxLpIS+dppO+7WVEqsSFnKN7uVqcka1
	 vLvoTvTzGmwCHNFJ7ZB+LFfU4gWUTAVkXM0JDTIugYRRB5XXmSdEt9KC80GukSakuIAGC
	 MwYquS3s/8/6DzHw+JCw5tNVjxKQxPgTWqw+jYGkLm+iTfytimXeZQapU46FYXbp30w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442847;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=lqeuGRCKgxYc13oJhcv/TL1kVIz1jmTN7KZFSSmzwSE=;
	b=vRWXQXIYQ4xeU1HX9zzo5sQbZWGeFCW8nhMg0e4SdiYnyxHZjDzPvb1Q5F7/smaOdHPe
	 EC781fkg1gxhTGVQllhnA6+4nIucZICf+e2tHjbBc3w71XVVpv9YezJAUSfIgCn38vCAF
	 b1eIp4B2DyLfq/6rWwVNeVAb+Tb/x06W4ndVSy0Ln60FPm0QCAMDTWal/H1A5wNdQzUyb
	 s7IxKVqEbuqo5ebtvWKi4uSLseNonIJnXz6pyZyRRbjw9yAUNho376D9nqKuvQGhoqd07
	 lzt7yui+9UHL2G/tqRfvurKlYE4VervwL5GeGxhYnFgy7YLcHB6lFUiybPObxP9RZsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QGx5dDEt;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C8A5606A324;
	Wed, 16 Dec 2026 17:40:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C8A5606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QGx5dDEt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797442846; x=1828978846;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=lqeuGRCKgxYc13oJhcv/TL1kVIz1jmTN7KZFSSmzwSE=;
  b=QGx5dDEtniD1FErI97BeUtnxnV7TfIImbojlckb+fCBMfdxC0C4nqv87
   bbcC2sdRY8WiUZgVeZe5ukkYOHSy4gEsAELpjYwU1PjW8kbP0MfeAW/sf
   b67ov6XjVeC3nnBEZzYjfl7X+ZC17ylu7Pws5unagZdYvbXfZahRgFO3d
   89o4mR2oWR4HC1a/3k105RVZQkEyxhy15g9+zldMFbp/upQDJVeLudDAJ
   nCc5vdQHJtpQi2hpRq8HGUvEBwnEBtAV4Rk8lCz7qz6YO2BeChmjGybLL
   TJ+f8mtx7FVYmUucGmmhP3n+Aee43SmvlEMPH1HJlhiR4PEN3jSQXAgDo
   w==;
X-CSE-ConnectionGUID: WoL4PnezQWWcfWU0n+g/+w==
X-CSE-MsgGUID: B6tnNtcMSNaZH6/zpj9doQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6551089"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6551089"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:40:46 -0800
X-CSE-ConnectionGUID: PfKcXOiCSYugbxkDL/FEhw==
X-CSE-MsgGUID: 9sj32Oq8Tt+XkTDC6C/DgA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17516969"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO ahunter6-desk) ([10.245.244.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:40:39 -0800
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
Subject: [PATCH V2 04/14] perf/x86/intel/pt: Do not enable tracing for a stopped event
Date: Wed, 16 Dec 2026 19:39:48 +0200
Message-ID: <20261216173958.102826-5-adrian.hunter@intel.com>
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

An NMI can stop the event while pt_config_start() is enabling tracing,
for example a throttle of PT's group, or a PT PMI that cannot restart
tracing.  If the NMI lands just before tracing is enabled,
pt_config_start() enables it anyway.  Tracing then runs while perf
considers the event stopped, and in full-trace mode also after the NMI
has ended the AUX transaction, until the event is next stopped.

That can happen when pt_config_start() runs outside NMI context, for
example when a software event ends an AUX pause (aux_action=resume).

After enabling tracing, check whether the event has been stopped, and
if so, disable tracing again.  Tracing can then run only briefly, for a
few instructions plus any NMI that arrives in between.  An NMI that
arrives after the check disables tracing itself, because
pt_config_stop() now always does.

If the CPU supports multi-entry ToPA, that brief trace can only go to
free space in the buffer, because the driver makes the hardware stop
before it runs out of free space.  If the CPU supports only
single-entry ToPA, as the first generation of Intel PT does, the driver
passes the end of the buffer to userspace early, filled with zeros,
once the trace gets close to it.  So there is a small chance that the
brief trace overwrites some of those zeros after userspace has been
told they are ready to read.

Even brief tracing can move the output position.  The driver caches
the position so that it can skip writing MSRs that have not changed.
In full-trace mode, the NMI has already updated the cached position,
and nothing updates it again before tracing next starts, so it can be
out of date.  A later start could then skip a write that is needed,
and send trace to the wrong place, even outside the buffer.  So
invalidate the cached position whenever tracing is disabled again.

A PT PMI that cannot restart tracing marks the event stopped if
perf_aux_output_begin() fails, but not if pt_buffer_reset_markers()
fails.  Mark it stopped in both cases so that the check catches either.

Fixes: 08c7454ceb94 ("perf/x86/intel/pt: Add support for pause / resume")
Fixes: 9734e25fbf5a ("perf: Fix the throttle logic for a group")
Signed-off-by: Adrian Hunter <adrian.hunter@intel.com>
Cc: stable@vger.kernel.org
---
 arch/x86/events/intel/pt.c | 27 +++++++++++++++++++++++++--
 1 file changed, 25 insertions(+), 2 deletions(-)

diff --git a/arch/x86/events/intel/pt.c b/arch/x86/events/intel/pt.c
index 331d8ee12295..51b96af3b52a 100644
--- a/arch/x86/events/intel/pt.c
+++ b/arch/x86/events/intel/pt.c
@@ -416,6 +416,21 @@ static bool pt_event_valid(struct perf_event *event)
  * These all are cpu affine and operate on a local PT
  */
 
+/* Not a valid value for any of the cached Intel PT MSRs */
+#define PT_MSR_INVALID	BIT_ULL(63)
+
+/*
+ * If tracing ran briefly when it was meant to be off, the cached output
+ * position can be out of date. Writes that match the cache are skipped, so
+ * stale values could later send trace to the wrong place, even outside the
+ * buffer. Invalidate them so that they are written again.
+ */
+static void pt_invalidate_output_msrs(struct pt *pt)
+{
+	pt->output_base = PT_MSR_INVALID;
+	pt->output_mask = PT_MSR_INVALID;
+}
+
 static void pt_config_start(struct perf_event *event)
 {
 	struct pt *pt = this_cpu_ptr(&pt_ctx);
@@ -425,10 +440,17 @@ static void pt_config_start(struct perf_event *event)
 		return;
 
 	ctl |= RTIT_CTL_TRACEEN;
-	if (READ_ONCE(pt->vmx_on))
+	if (READ_ONCE(pt->vmx_on)) {
 		perf_aux_output_flag(&pt->handle, PERF_AUX_FLAG_PARTIAL);
-	else
+	} else {
 		wrmsrq(MSR_IA32_RTIT_CTL, ctl);
+		/* An NMI may have stopped tracing before the wrmsr */
+		if (READ_ONCE(event->hw.state) & PERF_HES_STOPPED) {
+			ctl &= ~RTIT_CTL_TRACEEN;
+			wrmsrq(MSR_IA32_RTIT_CTL, ctl);
+			pt_invalidate_output_msrs(pt);
+		}
+	}
 
 	WRITE_ONCE(event->hw.aux_config, ctl);
 }
@@ -1555,6 +1577,7 @@ void intel_pt_interrupt(void)
 		/* snapshot counters don't use PMI, so it's safe */
 		ret = pt_buffer_reset_markers(buf, &pt->handle);
 		if (ret) {
+			event->hw.state |= PERF_HES_STOPPED;
 			perf_aux_output_end(&pt->handle, 0);
 			WRITE_ONCE(pt->resume_allowed, 0);
 			return;
-- 
2.53.0

