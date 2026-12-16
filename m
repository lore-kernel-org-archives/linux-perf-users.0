Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442875;
	b=CWxw/x4SSSYKNpYeiQ2RbJUplGHbQw3MKC/3klA3rO9IdcyjcympUr5OJJkLCwkO+JBB
	 IHL0iPLMSc4hj24AqUvVvLiXLQIsdB8dU/z7XOqq6Q5Xkd+44Ypx0VVCc7h1ZnHRjdreT
	 snDPowznWlpHk/ClKbWBsL+R97lArhDATKtGnsQ3GbqGdTs8IHhAp46Bbm6TCreXgVmvH
	 dff1excWVALKfoRztlsgSBBJsj4WoF8SySSCmUD6OUnU38E4CSsZ/Xei2cp/pHTPwuCr5
	 L3bZvPmxN2saT3/+nED1qFQ558eBx1sZSUKnkx1zyP9MafjmZI7NlhXrRf/gilApr4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442875;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=JrtrGBfxP+RhDnkMgjnWXTBmLHElu3O6aTO3qFPyBn4=;
	b=EcUMfQY7uNQwx00Moxt3YsRZc6gWCxVJkmM3clr6EOwMFSpnsbj8Izg3RdLIQuboJdSL
	 v4GPb0tf/pvp9L0Z71+adlVKAW/RwozU5TcT3awxvGlm75dwE3fhu9mtusrNnxz/TZr6l
	 rra/HR4BsusVWDWbakH4/0jxcT3YgtLHP87RQ8QSq8s+Fy5idl5NF9LHg7gXPpHpAQhEw
	 y9PnVgauvXNqJu0IQZKMFrFEBtYx/hMg7VJCUagqgU8lX8rRqYx9C3ukoNce3E5rrvgQS
	 2VjPkQVJAY+vwf8wEwillwpoi6Q2PvUF+qBM5GHHIwbRC/3B98wfXpxoKv/TslCp3LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gDqpUJZj;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8AFF606A322;
	Wed, 16 Dec 2026 17:41:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8AFF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gDqpUJZj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797442875; x=1828978875;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=JrtrGBfxP+RhDnkMgjnWXTBmLHElu3O6aTO3qFPyBn4=;
  b=gDqpUJZjgkDnTy+OYtSpMXjL11Zcp4+wC5sRrm5Zpfxmoe6OT2Ku930g
   eQe1DZwe1yYH+NX/g18VymR5QzPgr3sW0pbLgBKEUU2w+d5rnpisD/fwt
   5rmDKVKexmKDF1DIK0u/dVmVNNcAPBnmmIN2+94giGZzs+PSV84UNkemF
   NaJBhI10Wwuo6oGVbX3IFp+WT4TPvFZ0O2Su8uukO+JSWFj7wQOAp5hSv
   x/Mhqu6bP/OrFR95Inoo9l9Z9tFaZC2roJZZFSkjwk4dvcAyxl4nne9G7
   jg1FB/5YWFXnI6ehYRSXlsGfd0s+ZMgOyAZITZl7tEedsluREHytN211U
   w==;
X-CSE-ConnectionGUID: o4KXxy6hQTiVzW5mmlf4dQ==
X-CSE-MsgGUID: cxTU+YxcR9yel4ittfpZmw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6551202"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6551202"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:41:14 -0800
X-CSE-ConnectionGUID: 52HCKgICTDKBTLFLDa1yhA==
X-CSE-MsgGUID: yc/WWCUrRwWzSF7XFsy09Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17517224"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO ahunter6-desk) ([10.245.244.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:41:08 -0800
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
Subject: [PATCH V2 08/14] perf/x86/intel/pt: Zero-fill AUX samples from full-trace buffers
Date: Wed, 16 Dec 2026 19:39:52 +0200
Message-ID: <20261216173958.102826-9-adrian.hunter@intel.com>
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

The driver supports AUX sampling only in snapshot mode.  An AUX buffer
that is mapped writable is in full-trace mode instead, and
pt_event_snapshot_aux() warns if it is asked to sample one.  However,
nothing prevents that.  A PT group leader with a full-trace AUX buffer
and a sampling sibling can be set up with plain system calls, by an
unprivileged user at the default perf_event_paranoid.

Every AUX sample then hits WARN_ON_ONCE(!buf->snapshot) in
pt_event_snapshot_aux(), which returns 0.  perf core has already reserved
the space for the sample, so perf_aux_sample_output() also warns that
the pad is too big, writes 8 zero bytes, and leaves the rest of the AUX
payload with stale ring buffer contents.

pt_buffer_setup_aux() is meant to refuse a full-trace AUX buffer for an
event that is AUX sampled, but its check never fires.  It tests
aux_sample_size on the PT event, whereas aux_sample_size is set on the
sampling event, which must be in a group led by the PT event.  A PT event
with aux_sample_size would itself need a PT group leader, which
PERF_PMU_CAP_EXCLUSIVE does not allow.

Instead of warning, fill a non-snapshot AUX sample with zeroes, which
decode as PAD packets, so the sample is well formed and contains no
trace.  pt_event_snapshot_aux() then returns before touching the AUX
buffer or the tracing state, so it does not race with the PT PMI that
full-trace mode uses.

Remove the check in pt_buffer_setup_aux().  Fixing it would not be
enough, because a sampling event can be added to the group after the AUX
buffer is mapped.

Fixes: 25e8920b301c ("perf/x86/intel/pt: Add sampling support")
Signed-off-by: Adrian Hunter <adrian.hunter@intel.com>
Cc: stable@vger.kernel.org
---
 arch/x86/events/intel/pt.c | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/arch/x86/events/intel/pt.c b/arch/x86/events/intel/pt.c
index 4a3069826dc0..ca7d88308dd7 100644
--- a/arch/x86/events/intel/pt.c
+++ b/arch/x86/events/intel/pt.c
@@ -1361,13 +1361,6 @@ pt_buffer_setup_aux(struct perf_event *event, void **pages,
 	if (!nr_pages)
 		return NULL;
 
-	/*
-	 * Only support AUX sampling in snapshot mode, where we don't
-	 * generate NMIs.
-	 */
-	if (event->attr.aux_sample_size && !snapshot)
-		return NULL;
-
 	if (cpu == -1)
 		cpu = raw_smp_processor_id();
 	node = cpu_to_node(cpu);
@@ -1822,11 +1815,12 @@ static long pt_event_snapshot_aux(struct perf_event *event,
 		return pt_output_zeroes(handle, size);
 
 	/*
-	 * Sampling is only allowed on snapshot events;
-	 * see pt_buffer_setup_aux().
+	 * AUX sampling is only supported in snapshot mode, but nothing
+	 * prevents a full-trace buffer from being sampled. Fill such a sample
+	 * with zeroes.
 	 */
-	if (WARN_ON_ONCE(!buf->snapshot))
-		return 0;
+	if (!buf->snapshot)
+		return pt_output_zeroes(handle, size);
 
 	/* Prevent pause/resume from attempting to start/stop tracing */
 	WRITE_ONCE(pt->pause_allowed, 0);
-- 
2.53.0

