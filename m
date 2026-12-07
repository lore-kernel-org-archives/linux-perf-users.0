Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618199;
	b=5F60Tm+Hk7UaUYwe/9EUPmKEnTam4bIfNajsLyfp86hZu4/4KnIGc5K8MVzhvzzdtkUd
	 CWTc5CopFHCGFLGFkAhN860bw9Mgj8dZqcD75xWx1Mtywzz3a/sUYHQw3mJtOVi4EaDZD
	 lKyZqWP9qMRqnS4HJqYwu4oEdvJgfjPg8y2BEgtjRI7OJCigt9qjLaXtpDiCTg+3iLUif
	 B/iCRUj5pJJC3HiC5vMTGJowy7XpIEMluDqpH9G41how7HE2k4AHADFajHrVcx+tM2b4z
	 uWxQ5ngc01oIknZEhnR/WZstYs8ZgGDiKzpvm11tfb6ITsYpSIupI/mX+UwEeQ0tDIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=wlRcQGfbsS6eOLKSwCISKpfpS572n99DQC0sAsQfx8A=;
	b=JJS284Inic2BGlq7hZj3NShi1lfOFmp+4uLcJd1oinFK6ikG8wckyPxMLLd9fHcMKi1J
	 qYdJaGnvucYvdApkZoebSNfFuxu/w8haSUcxvkt5V7/FDkzzPyuNrbKZ8HSS5zuEPIjPZ
	 54pAZtzCrDwJXkngdg6g6X0vAWmN9tbqW/Wii2wyiFFk5NjhQ9P60VRyKpILqjBBzYA4R
	 vAKEuTyd6IFmUF9TtGi2wpkleGgBqmPrqD3DOes/hx7CpT5dGAkge36d+f9pjgOwkegjf
	 dzfc6Xm5Sf6YvkxdldFsxonZIJ8ND14GGUHB2rXH1g74WvpGWxFgXLRFJs8zIa3GlIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X4nRoivK;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06900606A31F
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 04:36:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06900606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X4nRoivK
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386c3309469so4906420eec.0
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 20:36:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796618198; x=1797222998; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wlRcQGfbsS6eOLKSwCISKpfpS572n99DQC0sAsQfx8A=;
        b=X4nRoivKNSQozDMUDICPvD7fsZ0ebus236xPzQ4dTyoau/UhOnRe2SNlNTmmKrMcxr
         k6ya1nAtCSTwyOOS2j13Sf1dxJiKpa5wqZ3GxtbpLiaUz62U7PrZ82OR1AkknykJXt44
         kBuAJusMm5N6R7mffZiaq2/P7T8cZZnBsYLFKLYUZBHWF7dQrJaS/X6Er5dooqI9tWI0
         gSizRIe5k/FGLi3q27/n4WR+1y0HpmGfdDOaUrPwZuh9r7JfLiX7qpmw/qRxt15vA+P7
         sdTFNGcfwNSfSj4y5xl7g6mJj8I3pZ8be8CDwPBREApyii/LrSqzshEbJa5guVoPzLQa
         MN3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618198; x=1797222998;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wlRcQGfbsS6eOLKSwCISKpfpS572n99DQC0sAsQfx8A=;
        b=Pm+OUbjVd3G5iYuT8Fi7I34FQx+cXa1Asqz+FXAWGCQnFGnKtRS8xgc+q732xVo3+F
         K/sAjKjsNhjdfYhx91WJJwt5I0ERkF6UODh9uw/3nvdtLjGik/7KjFhmLYeh3giHLUf+
         2c+/orJZCnrnqbL7kv23ogY42sBXiW7Dd1tCLORf28f10VCTSCE9eL0hMMkoSJAmZGEf
         7poQeHbctKrANoiiIJKwf7op1nNeeocr5VeyjgVMkcJjf82qJ2sdn5BhKhC3k6AfhEZ5
         Y2ij6mMqXndvk0397DG66FM21KADePZSzNtVwQ6JgHhpaw2B0250Kf2kTE/0zNTH0n/W
         s5UA==
X-Gm-Message-State: APuU4Z9J+FavX2vtUjkF9RxooDtOET0jsJwgcYjh48zZ0C4EvniXUn4k
	IjNre1E9xEDb7/V3qmOQidbWtKGGtzPkM8Gvm1E5hLaKkDM/ge8CpbWWs9ahDP7asDtylSdrvYS
	0RDXvjyfqWw==
X-Received: from dlfd21-n2.prod.google.com ([2002:a05:701a:c9d5:20b0:1b5:39fb:c6a3])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:4509:10b0:152:9e88:daaa
 with SMTP id a92af1059eb24-1b5d7270d1dmr8794515c88.36.1796618197963; Sun, 06
 Dec 2026 20:36:37 -0800 (PST)
Date: Sun,  6 Dec 2026 20:35:33 -0800
In-Reply-To: <20261207043534.1163844-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207043534.1163844-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207043534.1163844-16-irogers@google.com>
Subject: [PATCH v4 15/16] perf docs: Add perf-sysinfo man page
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Document the 'perf sysinfo' subcommand and its options in
Documentation/perf-sysinfo.txt and link it from Documentation/perf.txt.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/Documentation/perf-sysinfo.txt | 116 ++++++++++++++++++++++
 tools/perf/Documentation/perf.txt         |   2 +-
 2 files changed, 117 insertions(+), 1 deletion(-)
 create mode 100644 tools/perf/Documentation/perf-sysinfo.txt

diff --git a/tools/perf/Documentation/perf-sysinfo.txt b/tools/perf/Documentation/perf-sysinfo.txt
new file mode 100644
index 000000000000..15f4cced8b61
--- /dev/null
+++ b/tools/perf/Documentation/perf-sysinfo.txt
@@ -0,0 +1,116 @@
+perf-sysinfo(1)
+===============
+
+NAME
+----
+perf-sysinfo - Display and probe PMU and system performance monitoring information
+
+SYNOPSIS
+--------
+[verse]
+'perf sysinfo' [<options>] [pmu_glob ...]
+
+DESCRIPTION
+-----------
+This command displays a summary of the performance monitoring capabilities of
+the current system or a perf.data file, including core PMU features (precise
+sampling, branch stack sampling, user-space counter reading, memory profiling,
+and hardware AUX trace PMUs), memory and PCIe/IO interconnect bus bandwidth
+monitoring support, total events and metrics, pipeline metric drill-down levels
+discovered via '<metric>_group' hierarchies, and an overall system rating.
+
+When '-p'/'--pmus', '-v'/'--verbose', or '-a'/'--all' is specified, it also
+displays detailed information for each PMU alongside the summary, including its
+perf_event_attr type, kind (core, uncore, software, auxtrace, tool, hwmon,
+drm), CPUs/cpumask, capabilities, sysfs format bitfields, event counts, and
+memory profiling events.  When PMU filter globs are given, only detailed
+information for matching PMUs is displayed (omitting the summary).  When
+'-j'/'--json' is specified, only a JSON array of PMU objects is emitted.
+
+When run on a live system (without '-i'/'--input' and with probing enabled),
+it also actively probes the kernel via 'perf_event_open' to determine:
+
+- Supported modes (counting, interrupt-based sampling, branch_stack sampling)
+- Supported precise sampling levels, skid semantics, and empirically measured
+  branch instruction skid (minimum, maximum, average instructions from the
+  branch and zero-skid sample ratio) at each supported precision level:
+  0 ('SAMPLE_IP' can have arbitrary skid), ':p' / 1 ('SAMPLE_IP' must have
+  constant skid), ':pp' / 2 ('SAMPLE_IP' requested to have 0 skid), and
+  ':ppp' / 3 ('SAMPLE_IP' must have 0 skid, or uses randomization to avoid
+  sample shadowing effects)
+- Supported 'perf_event_sample_format' sample types ('ip', 'tid', 'time',
+  'addr', 'read', 'callchain', 'id', 'cpu', 'period', 'stream_id', 'raw',
+  'branch_stack', 'regs_user', 'stack_user', 'weight', 'data_src',
+  'identifier', 'transaction', 'regs_intr', 'phys_addr', 'aux', 'cgroup',
+  'data_page_size', 'code_page_size', 'weight_struct')
+- Supported user and interrupt registers for 'PERF_SAMPLE_REGS_USER' and
+  'PERF_SAMPLE_REGS_INTR', listing separately the interrupt registers that
+  can only be sampled with precise sampling (e.g. x86 XMM registers captured
+  by PEBS)
+- Supported memory profiling events ('ldlat-loads', 'ldlat-stores', 'mem-ldst')
+  and their supported memory sample types ('data_src', 'addr', 'weight', etc.)
+- Supported privilege/exclusion modifiers ('exclude_user', 'exclude_kernel',
+  'exclude_hv', 'exclude_idle', 'exclude_host', 'exclude_guest')
+- Supported execution features ('leader_sampling', 'sw_grouping', 'inherit',
+  'sample_freq', 'write_backward', 'callchain', 'data_src', 'weight',
+  'pinned', 'exclusive', 'format_lost', 'auto_counter_reload',
+  'aux_start_paused', 'aux_pause', 'aux_resume', 'aux_sample', 'user_rdpmc',
+  'user_time', 'user_time_zero', 'user_time_short') and hardware counter
+  bit-width ('pmc_width') when user-space counter reading is supported
+- Maximum number of events in a group counted simultaneously, without
+  multiplexing, and for core PMUs the maximum number of general-purpose
+  counter events. Groups larger than this may be accepted by
+  'perf_event_open' but can't be counted together
+
+At the end of text output when no PMU filter globs are specified, a summary
+section reports overall core PMU capabilities (including hardware AUX trace
+PMUs), memory and PCIe/IO interconnect bus bandwidth monitoring support, total
+events and metrics, and pipeline metric drill-down levels discovered via
+'<metric>_group' hierarchies.
+
+By default, numbered uncore PMU instances sharing a common prefix are collapsed
+into a single entry showing the instance count, unless '-v'/'--verbose' or
+'-a'/'--all' is specified.
+
+OPTIONS
+-------
+-i::
+--input=::
+	Input file name to read PMU information from (e.g. perf.data).
+
+-f::
+--force::
+	Don't complain, do it (when reading input perf.data file).
+
+-o::
+--output=::
+	Output file name.
+
+-p::
+--pmus::
+	Display detailed information for each PMU in addition to the system
+	summary.
+
+-j::
+--json::
+	Encode per-PMU information as a JSON array (omits the text summary).
+
+-a::
+--all::
+-v::
+--verbose::
+	Display all PMUs including all similar PMUs with alphanumeric suffixes
+	instead of collapsing numbered uncore PMU instances.
+
+--probe::
+--no-probe::
+	Enable or disable active kernel probing of PMU capabilities on the live
+	system (default: enabled).
+
+--debug::
+	Enable debugging output.
+
+SEE ALSO
+--------
+linkperf:perf-list[1], linkperf:perf-evlist[1], linkperf:perf-stat[1],
+linkperf:perf-record[1]
diff --git a/tools/perf/Documentation/perf.txt b/tools/perf/Documentation/perf.txt
index cbcc2e4d557e..0890dd5a1794 100644
--- a/tools/perf/Documentation/perf.txt
+++ b/tools/perf/Documentation/perf.txt
@@ -92,5 +92,5 @@ linkperf:perf-help[1], linkperf:perf-inject[1],
 linkperf:perf-intel-pt[1], linkperf:perf-iostat[1], linkperf:perf-kallsyms[1],
 linkperf:perf-kmem[1], linkperf:perf-kvm[1], linkperf:perf-lock[1],
 linkperf:perf-mem[1], linkperf:perf-probe[1], linkperf:perf-sched[1],
-linkperf:perf-script[1], linkperf:perf-test[1],
+linkperf:perf-script[1], linkperf:perf-sysinfo[1], linkperf:perf-test[1],
 linkperf:perf-trace[1], linkperf:perf-version[1]
-- 
2.56.1.915.g69d5ec7298-goog

