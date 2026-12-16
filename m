Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442868;
	b=uLc6u0CcPX0n+W00dfIG9/djnjduCFdvPTaoJwJm3QNm3u1EoNNRBdqhSKzQrb7MUmEr
	 GAojPy6VhnLlBNqo2/Fia4kFyoPxXLIBhJGqibxU5+yoNKOiDgK284qr37PK0Wzs0QPSi
	 5VJg6qImbtdtrWqqhpOSPrX7JTOnvvSdrvgNybFn0OViomviw6NYlh2xWbvHB56X2a5rt
	 y5/IFTeuBM3jjdnII5nt6LXEHSMng+9OlBesb0xY+3l317OvDjc3zVziwPKZVnsTpNFTy
	 pFREmDBfvoljRzhnG1lZJhyNO0MHez0rx1qmR7GO7ZxPgNibu/6+4J1JkQFVHCr0mJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442868;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=c+pH8EYy9vIv+vAAGIz/Q2BMv0yn8633OPbItj2Sghs=;
	b=bpSnkf1F/2P35p1Cim4UeCn9LXoK9ysicNob1y0JcG/t+ID2ub+wGsA99Uv03UrG2dQ4
	 98ngqs/cpT06xXhA5IuChCATKlw/TVgj6KivXDFQy/Jv61ycYsntyhdsJRPo9qeIXgcO2
	 uSqiVCh9XVXMVcSqAhyBMyuBiyRTWhY0bgn0sZ13XATbFUDLA6rmFfjD4b3PSQUfKSG4t
	 CPAtMbDXZ32QMuObemDB0hGW23JJ5YgLjiqE6V7a1Q0JK76eD7UYkL8q+BDXjzt0gGyze
	 6tw1DZepE+YLfJfIj9CIPr4T7pRsUX6ibWwM0+rjshUVyq0xIv2DDs3YnywRAH3Bnqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BVApLTs0;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E898606A333;
	Wed, 16 Dec 2026 17:41:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E898606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BVApLTs0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797442868; x=1828978868;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=c+pH8EYy9vIv+vAAGIz/Q2BMv0yn8633OPbItj2Sghs=;
  b=BVApLTs0eE+wJBV6LprdADenmm/jlVKS4NGSMn+WupsLmpNdngSkheIp
   CW13Dv/O70JY4JTaB2RfOKXOyzB4eKx3WFj45r2k4nvLp5xmCv/ow354A
   sjXvKWv47AH6Wywxt7JGgtA4f6Nm/KthljwdQ0faWGkfC2F1KjG3NJDjI
   XEnZFJ7MXFM1Ayuh7IxR0JZzqjAqX9K4IoIsI98U1UgS9rt1it9nnWBgY
   mT74iQ35mvMRFLw2g6EnBe+zqNBrvk4mRsbF/QwTr1r1StQWNgLcKjoTH
   DEqfdsHwlh9qldJwt40TR9ahDHHnf8oopckqEvAuomkCsO823j0vJmucF
   g==;
X-CSE-ConnectionGUID: x5HwxmJgRJCQJk++tGqudg==
X-CSE-MsgGUID: MNfqNvTlQvyISGYhDsDbNA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6551171"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6551171"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:41:08 -0800
X-CSE-ConnectionGUID: 0QAfEQPyQCeemEVQ6Tuv9w==
X-CSE-MsgGUID: 8FaPhE2ySmSwxIRR0vau+Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17517183"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO ahunter6-desk) ([10.245.244.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:41:00 -0800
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
Subject: [PATCH V2 07/14] perf/x86/intel/pt: Zero-fill AUX samples with no AUX transaction open
Date: Wed, 16 Dec 2026 19:39:51 +0200
Message-ID: <20261216173958.102826-8-adrian.hunter@intel.com>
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

An AUX sample is a copy of the most recent Intel PT trace data, up to
aux_sample_size bytes, added to a sample of another event in the group.
pt_event_snapshot_aux() must only copy it while an AUX transaction is
open, because otherwise no reference to the AUX buffer is held.

With no transaction open, pt_event_snapshot_aux() hits
WARN_ON_ONCE(!buf) and returns 0.  perf core has already reserved
data->aux_size bytes for the sample, so perf_aux_sample_output() also
warns that the pad is too big, writes 8 zero bytes, and leaves the rest
of the AUX payload with stale ring buffer contents.

That can happen because a PT event can be active with no transaction
open:

 - between the stop and the start, when perf_event_stop() restarts the
   event (address filter update) or PERF_EVENT_IOC_PERIOD is used on it

 - after perf_event_stop() stops the event without restarting it (AUX
   munmap, set-output)

 - after a throttle in full-trace mode.  A full-trace AUX buffer is not
   meant to be AUX sampled, but pt_buffer_setup_aux() does not prevent
   it.

A hardware sampling event's overflow is an NMI, so it can land in any of
those places.

Fill the reserved space with zeroes instead of warning.  Zeroes decode as
PAD packets, so the sample is well formed and contains no trace.

A throttle in snapshot mode is not affected: pt_event_stop() without
PERF_EF_UPDATE leaves the transaction open, so that the overflow that
caused the throttle still gets its AUX sample.

Fixes: 25e8920b301c ("perf/x86/intel/pt: Add sampling support")
Signed-off-by: Adrian Hunter <adrian.hunter@intel.com>
Cc: stable@vger.kernel.org
---
 arch/x86/events/intel/pt.c | 25 +++++++++++++++++++++++--
 1 file changed, 23 insertions(+), 2 deletions(-)

diff --git a/arch/x86/events/intel/pt.c b/arch/x86/events/intel/pt.c
index 9ec21b4cf2c3..4a3069826dc0 100644
--- a/arch/x86/events/intel/pt.c
+++ b/arch/x86/events/intel/pt.c
@@ -1788,6 +1788,22 @@ static void pt_event_stop(struct perf_event *event, int mode)
 	}
 }
 
+/* Write @size zero bytes, which decode as PAD packets */
+static long pt_output_zeroes(struct perf_output_handle *handle, unsigned long size)
+{
+	const void *zero = page_address(ZERO_PAGE(0));
+	unsigned long len;
+	long ret = size;
+
+	for (; size; size -= len) {
+		len = min(size, PAGE_SIZE);
+		if (perf_output_copy(handle, zero, len))
+			return -EFAULT;
+	}
+
+	return ret;
+}
+
 static long pt_event_snapshot_aux(struct perf_event *event,
 				  struct perf_output_handle *handle,
 				  unsigned long size)
@@ -1797,8 +1813,13 @@ static long pt_event_snapshot_aux(struct perf_event *event,
 	unsigned long from = 0, to;
 	long ret;
 
-	if (WARN_ON_ONCE(!buf))
-		return 0;
+	/*
+	 * With no AUX transaction open, the AUX buffer must not be read. perf
+	 * core has already reserved space for the sample, so fill it with
+	 * zeroes.
+	 */
+	if (!buf)
+		return pt_output_zeroes(handle, size);
 
 	/*
 	 * Sampling is only allowed on snapshot events;
-- 
2.53.0

