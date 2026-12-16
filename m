Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442840;
	b=zyI3iDjdk/B2l1NCWbglpR7L7YBt1QF/yoGo5r/+yx3e3NTfP4tijUZSTof9T+r/wwdN
	 3UVSXpgFYZHLnPL4/mElOxYVOWYvYIWFerXoVOv3J4Qd7HkRp/jAV4fIkmzORqm8FrSx9
	 /UMVScwU5XZbHfaX+8FbJ58sUvGmEacQkOBjM1Ybm8YdYvMvyWX3NANtvr5uWuu5fQR2X
	 s+BR6IDuckdbtoA0E+7AjgYQs6eXLvBHpFUaFYXhnLtrWXNtO/TEUgtFx8kbjzgyHtJpF
	 l/lnntj0X/5UYhtPxe7Ql64mFNTdFlzIcGcNneVllj6nYVmQQLsHpmJOAy1Rgp+1VIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442840;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=QwikWzLvnRyW/FmGcNT0hwLecouUb5BxBfSWR6nRrrk=;
	b=dPTNWjsAr6QjWHZ9wflh/uWmwxfnjAbHc3MlJeFK82Y/STuPkO+f6IZVM3gQFIbJeOb1
	 Wxm2139BJ+uYltOS/eSetnLU0M83cu+E5QqYf4PHF3wz+ezuzZJLfQ6Iqq5YNCRHs7EMI
	 Ha50XQq+tZ9+BIc3Cy79L96PHU6cSSS3+JlDrZeHDpOI894F3ZT8HuChYph1Trtz/6MMU
	 sHE0ZfZfe7Glfh+sL3VQ1AOC4oydjkq2Dn5T/AmfCCnzoq6xVzT1LsngbaAEzC99ygTor
	 KDB6hrKwATThGMby3YqvJOSZ+ZUSGHOnTXwrLelT/qn0aldjHCMvdBFaxihtg3LV1sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Kx301u+7;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E923606A321;
	Wed, 16 Dec 2026 17:40:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E923606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Kx301u+7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797442840; x=1828978840;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=QwikWzLvnRyW/FmGcNT0hwLecouUb5BxBfSWR6nRrrk=;
  b=Kx301u+7vR3bZ7QSAkY4lh7OKPLP0bvobskbtqU5yKCXccXspB2EQVxb
   Ke7o6bpIdzFQg9PiOzpCecywWijB6QNr1+phUNTOctjqNM7sQhFnBSS+0
   EXzALUXpuCPVPYIEZ3qKHaV4e+MEA9PmcFHfNFNF49HZbQX7tg2PzTkha
   4H17mQXpGhsS771fuNmIrTdk6CmtkFIBYW0uY5lJAWMH5FFPpx+rAErIj
   rpaFXSE3IocXt8mSe+ZFvTZJLC6AwC7tr+2q/+Hmq7jS3we6prh608Hio
   FnAbf5RGs3fbIPgv5J6OfyZIHPISbiMZHcGP+bw9HFEepEQ/TpAeOTu8g
   Q==;
X-CSE-ConnectionGUID: jdox6nikQjKkxHbOhE2FDA==
X-CSE-MsgGUID: Q6qj5Fz/SWqK5eD5Xye8mg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6551065"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6551065"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:40:39 -0800
X-CSE-ConnectionGUID: h+7ZtAceQsKLgTiLG7ixmA==
X-CSE-MsgGUID: HiYF3o9OSFCFvZrXN1liQw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17516928"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO ahunter6-desk) ([10.245.244.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:40:32 -0800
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
Subject: [PATCH V2 03/14] perf/x86/intel/pt: Always clear TraceEn in pt_config_stop()
Date: Wed, 16 Dec 2026 19:39:47 +0200
Message-ID: <20261216173958.102826-4-adrian.hunter@intel.com>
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

pt_config_stop() assumes tracing is already stopped if TraceEn is clear
in event->hw.aux_config, and skips writing IA32_RTIT_CTL.

However, event->hw.aux_config is not guaranteed to match the hardware.
pt_config_start() enables tracing by writing IA32_RTIT_CTL before
updating aux_config, so an NMI can observe TraceEn clear in aux_config
while tracing is already enabled.

That can happen when pt_event_start() with PERF_EF_RESUME is triggered
by a software event, such as a tracepoint with aux_action=resume, because
pt_config_start() then runs outside NMI context.  If a PT PMI, or
throttling of PT's group, occurs in the window before aux_config is
updated, pt_config_stop() returns without disabling tracing.

Subsequent PMI handling then proceeds as though tracing has stopped even
though TraceEn remains set.  For example, pt_handle_status() may write
IA32_RTIT_STATUS and intel_pt_interrupt() may reprogram output MSRs while
tracing is still enabled, both of which result in #GP.  A throttle may
also mark the event stopped and, in full-trace mode, end the AUX
transaction while tracing continues.

The window is only a few instructions wide, making the race extremely
unlikely, but there is no need for pt_config_stop() to depend on
aux_config being synchronized with the hardware.

Remove the early return so that pt_config_stop() always clears TraceEn
in hardware.  Clearing TraceEn is a valid write in all cases except one:
some CPUs do not allow IA32_RTIT_CTL to be written while VMX is on, but
the existing vmx_on check already handles that case.  Apart from the race
above, the additional write occurs only when tracing is already
disabled, such as when stopping a paused event.

Fixes: 08c7454ceb94 ("perf/x86/intel/pt: Add support for pause / resume")
Signed-off-by: Adrian Hunter <adrian.hunter@intel.com>
Cc: stable@vger.kernel.org
---
 arch/x86/events/intel/pt.c | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/arch/x86/events/intel/pt.c b/arch/x86/events/intel/pt.c
index f3718bc5fb9d..331d8ee12295 100644
--- a/arch/x86/events/intel/pt.c
+++ b/arch/x86/events/intel/pt.c
@@ -572,10 +572,6 @@ static void pt_config_stop(struct perf_event *event)
 	struct pt *pt = this_cpu_ptr(&pt_ctx);
 	u64 ctl = READ_ONCE(event->hw.aux_config);
 
-	/* may be already stopped by a PMI */
-	if (!(ctl & RTIT_CTL_TRACEEN))
-		return;
-
 	ctl &= ~RTIT_CTL_TRACEEN;
 	/*
 	 * vmx_on is set before VMXON clears MSR_IA32_RTIT_CTL, so tracing may
-- 
2.53.0

