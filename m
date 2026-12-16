Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442897;
	b=BqXfUjlOxE+ZkYP4WiktrDujL9N76xg/tv100jfibmDp/SDHbPmhydybF/7MeCkbUGF0
	 Ql7OWDGfmz860o1nxcjngE0NdhJCu68ep3ba6ZX9PF2iFfHzMB0F3o0k1tF2z8/JyJGL6
	 PShyfR0dxtnJyKz+Wxx/jXNhcGVQ03ZLqUShjhgk1+4trCljUAMfwQBCvXrGTdGchWWkM
	 mVhGrB7dbcwGp1EmjA4BUKlYXy/Gg4lWeXVpyzkxQEQnVnWGlTfX27QPW7qPncHavWmpJ
	 7XfBWfhohQuT+7ReAzi98GgfhdSUqJjMzZV2NnXsO1VPveori1eFgUwDlU2/D1M3oow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442897;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=jxzSzq9u6rTXE1wzZUsMvG2SwSFd7Dych068jsE0wUI=;
	b=gpHELGlxYDfLmGEKaMygXYO+Gc2ikprFTwf8DUqOv56QhdUogHho0HC+ZRAd/guBMbXA
	 Yk1ffstVh+4c6pN5deAQkvqHXjyo76OKSOb0+rjEFqTNQmHHfSSEwF9OeVDGKdf/ZYJ02
	 ezbO7NihrQz7KrQHBS9nnO5NxyyJRJUpjjL7d+EMRq1hqG/V5+Rx7V3XhR6Rllir3UK5+
	 W0V6N6jTVfezWIssxDD4x4hsqm80bNZkdzAClVM8YatgSw7AY6W3lXGP58CZETGWw8w2f
	 faNoriYpt+roBNsGjeyXy6M0WhRT78iWeqti4wejrtWzHq859t9b7+oFBCA4IAr/KtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Siz6Ewk1;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EDE0606A33E;
	Wed, 16 Dec 2026 17:41:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EDE0606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Siz6Ewk1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797442896; x=1828978896;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=jxzSzq9u6rTXE1wzZUsMvG2SwSFd7Dych068jsE0wUI=;
  b=Siz6Ewk1SJqyerKHLPNAsnl1TbrcZp/IIvhZnHJF+lGsUHNQYDPI/3JB
   U5zaHKipvGHmkw+AjAHXpQcSfBaPEwfXhZW3YFKo8He64/Ui593rzRZm+
   41iZ4LOUDVUo9lwjXOs6Dsb6hSr/m/8VeoSGt1vTv6qdYQdZlvGNRDtfs
   X4/bBTNt4U9FkjN8/TeftE+qAmaY220gJt70xsmPahgIQwBIWk3qCTINw
   1UbfC2BAgr0l2IxyetDh67IuRoTyFaSYYAViOgciGk9/UcqurC/SznO0o
   jmL2PO5wtTLYYYxWoVRwr2Eu0dCm0uQUKtI58c3SmSAFemdDe9EnAXYMz
   A==;
X-CSE-ConnectionGUID: 9YosEzEcQkGe7aL3pdTSHg==
X-CSE-MsgGUID: LSQ3PHESRa25fD0aJ5RH1A==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6551291"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6551291"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:41:35 -0800
X-CSE-ConnectionGUID: cnPln1QVT4qoTqhSsU0w3A==
X-CSE-MsgGUID: piR4lQaPRyWA4ParPxRmhQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17517292"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO ahunter6-desk) ([10.245.244.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:41:29 -0800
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
Subject: [PATCH V2 11/14] perf/x86/intel/pt: Cache address filter MSRs in u64 arrays
Date: Wed, 16 Dec 2026 19:39:55 +0200
Message-ID: <20261216173958.102826-12-adrian.hunter@intel.com>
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

The per-CPU struct pt caches the last values written to
IA32_RTIT_ADDRn_A/B in a struct pt_filters, of which only the msr_a and
msr_b members are used.  Those are unsigned long, so on 32-bit systems
they cannot hold a value that is invalid for the 64-bit MSRs.

In preparation for invalidating the cached values, replace the cached
pt_filters structure with dedicated u64 arrays, so that an invalid value
can also be represented on 32-bit systems.

No functional change.

Signed-off-by: Adrian Hunter <adrian.hunter@intel.com>
Cc: stable@vger.kernel.org
---
 arch/x86/events/intel/pt.c | 8 ++++----
 arch/x86/events/intel/pt.h | 6 ++++--
 2 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/arch/x86/events/intel/pt.c b/arch/x86/events/intel/pt.c
index 6db104fdd888..5a508b34f621 100644
--- a/arch/x86/events/intel/pt.c
+++ b/arch/x86/events/intel/pt.c
@@ -508,14 +508,14 @@ static u64 pt_config_filters(struct perf_event *event)
 		 */
 
 		/* avoid redundant msr writes */
-		if (pt->filters.filter[range].msr_a != filter->msr_a) {
+		if (pt->addr_a[range] != filter->msr_a) {
 			wrmsrq(pt_address_ranges[range].msr_a, filter->msr_a);
-			pt->filters.filter[range].msr_a = filter->msr_a;
+			pt->addr_a[range] = filter->msr_a;
 		}
 
-		if (pt->filters.filter[range].msr_b != filter->msr_b) {
+		if (pt->addr_b[range] != filter->msr_b) {
 			wrmsrq(pt_address_ranges[range].msr_b, filter->msr_b);
-			pt->filters.filter[range].msr_b = filter->msr_b;
+			pt->addr_b[range] = filter->msr_b;
 		}
 
 		rtit_ctl |= (u64)filter->config << pt_address_ranges[range].reg_off;
diff --git a/arch/x86/events/intel/pt.h b/arch/x86/events/intel/pt.h
index 0b4a4eb78e4b..7e0ce02641e4 100644
--- a/arch/x86/events/intel/pt.h
+++ b/arch/x86/events/intel/pt.h
@@ -111,7 +111,8 @@ struct pt_filters {
 /**
  * struct pt - per-cpu pt context
  * @handle:		perf output handle
- * @filters:		last configured filters
+ * @addr_a:		cached RTIT_ADDRn_A MSR values
+ * @addr_b:		cached RTIT_ADDRn_B MSR values
  * @handle_nmi:		PT PMI or throttle is safe to handle
  * @vmx_on:		1 if VMX is ON on this cpu
  * @pause_allowed:	PERF_EF_PAUSE is allowed to stop tracing
@@ -122,7 +123,8 @@ struct pt_filters {
  */
 struct pt {
 	struct perf_output_handle handle;
-	struct pt_filters	filters;
+	u64			addr_a[PT_FILTERS_NUM];
+	u64			addr_b[PT_FILTERS_NUM];
 	int			handle_nmi;
 	int			vmx_on;
 	int			pause_allowed;
-- 
2.53.0

