Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393821;
	b=255T0EZ2MF8L8q6XtfvrVDkeLW8EOY4ddKMqo6OfncWhD1608e6nrKw7MCrvIWvg/wfZ
	 L9C+K2GlXoaj5n/TMFZCEVrzvRq2IE3ldVS/xreRyOWZhxusX67m6L/a/lo94k0ibNxm6
	 GTyO6MW9VFbdnESkjyd8uJo1thHjrRMp+/fNNi5KuQpyuEVdCqpEhip9Oy0FFBzWgtMRj
	 B0I6CzmN/6bZyHwyS5UnERzZhmNHKbLjtnqlCccKkJe5ncU9bTSa2k/70mI+8kL+ZVihR
	 +vNgFIj5YET5ZSIMgJj6xcFfj3TK3HiFsf2RhWev5yM+EcaARtL/zOC8oUZF4v84oBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ku+CNhO/+9zUTa+JRhOpj86+sePMVzbexNJ+PGKY6GU=;
	b=hwY8HA/gsMvJM/+h2ZUXWrg+LAjFOfDbmFHfJFoyUJDOdSw4zrAM8PJ43sTJIi6R2Fmb
	 8aDUAsKdakMjlZj4cqIY/0dONg76T3RFJYYex16OtnVwbTybmAidcM1u7xkmsKoIFGX70
	 pAeB/HdmPs9uQCCFrnmfE/NAeHIBx0QGzXSZmy4o1yhucovf38vT/Cpr9r/BMPxg7wHGO
	 O3kiqYvsQcTMXqTlf8ZtPkVnOgnQfihOWgwWjcOkM6c5u7o8pNBCvsh9KmgyoZR9Q9URX
	 tBQPaFzCnd65DCqEy2u2yG2G6CnqUf577KVZgcwYmLvrzcg42krlMq1ol6GYuRpC6+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="p/9ODqXn";
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2EE2606A32D
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 04:03:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2EE2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p/9ODqXn
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a3c08d6928so2326544c88.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 20:03:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797393820; x=1797998620; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ku+CNhO/+9zUTa+JRhOpj86+sePMVzbexNJ+PGKY6GU=;
        b=p/9ODqXnPFv5AWGC9J2dXyvwAcXgFbxHTRYgSpLfPsL8hBUld7poui5F1q0r7SArtx
         WTHOGueU8Xf2gwl5MGi2GsiUMoWdFZnl0yzMGkptjiUwZskChz6g0I/3jXCpDVsa4yKo
         lOJDf/YupDZZbEyFxqrSWeyipkKkWsRFw2khRPWCNni4+QaiKDqkhQsVuu6MlTRY7yPi
         6tFIgxo7ja93xsKoeHwZ+FJjZPES1+zKaQ15ctjz2DH3yQp104zA75/G2nMZouElLsXi
         aoUXGEap7915XxkvoE0gJbnmXIJeYvut1s2c2bbV0lBmgfe51aI1/E0oLMqv90BsRZam
         JyJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797393820; x=1797998620;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ku+CNhO/+9zUTa+JRhOpj86+sePMVzbexNJ+PGKY6GU=;
        b=FO4p3Xikr4a2pzUto7UABmVLBTqwZdZSFicc6jlUk5Q6MDoHZXAN1dZ8xzDOsQVUcF
         0BHIwsJoZGw8kyfsHnhckOIAL2ImI8aFCY0mNGlAAFCSPkDKdjp2LroLspE5Kg69iUaJ
         sYac9rswAUK1cVquW4HbV6E4u97l9Li9cjdcRJ/th3yXkrMGSRHHc5kD8Ow8fIeN0BjV
         EBtDfogBu+YKDPC26a7pC4la0pzy5rjlf8+rxDnWfeRmXAIKpRrf2Xn3uO+SwCZg1pRJ
         KF16gQhd3q6MHafdfbGC43aVq9xA1DmmwQh2ap+/mP8OnzfA0MLMaxFJW6++03iHVOOK
         dpHg==
X-Forwarded-Encrypted: i=1; AL+hErGJPthOGa9HhRM7CPpIrF5h9rWnyk8y6mMqChP/5g4fvZEMjQlBaXSWPLuV2+AGcDnA2Ur166b1D6lx9buBubyx@vger.kernel.org
X-Gm-Message-State: AB4q+uFrua7QNsJXbTvbxe2ohloD0DkZY1L7xACGvp7OJ+Grw9BYvdgv
	FZ+bbH6Lc61ia5Jh8UZcffmBeymupMEiUjfEQxnz5BQ75OGEfCLIlLQL
X-Gm-Gg: AZFdTZez3n2MwiTOTHZeWMTLGKXM4F/voPc0A3O/oRLfO/lRmoM8pMfL+pyPkl+SF9c
	NqGsonXT+QX6j+9JrWwCDSd1uFoyDk8vjXye0+varI/mIRd43DpG2uHnpN1Lxcp4cWW3Q96mefi
	Yvd3oXV8LL/tcICgTGfQk5XYN0Jiuz+JypzrzGhvagUGwVkW0Z61OOnLRzv1g4UzIOXSVLFSsjd
	N5OLApyHYnXBOENSvA7xG3EoY9yGVJlcT/6knmUoi8fax4CzMsoTPefkFJVLr4ch/+Rr4nP6QMV
	XPT/i2k2wEbUWi9HSpctDR6tMLU1x6fmzIv6ihb5gei53nsxlP3ftmBmU5dcQZDfDt9owi9GPO5
	IXWUZ5h2109unPUC5VmptUbHfiB5msciannUiFbwRmQuItOX+QwrwPlecli3F8DXRvO0LxShK/i
	UFp9r0GldBprW2/Y5smGM1k3YV41POFZMGN0IRG/YbNc39gIO/1I5XqHROlEArHYZHzOC5+nRoP
	XUlWrk8+Smu5ZlWe9EbzXWEKs9pxYB5XgUbpuGVtwNbOl3R/SPiNhJLII8i9RFCVBC97ABGGAf+
	TYoWf5KkOjtppWdkaoE38HLo0kKM5Nx83NGU38mQLDVFsjG+ApHX0szuyjAPLBuSsInfpjUwaQ+
	7lg==
X-Received: by 2002:a05:7300:8189:b0:376:203e:7d7b with SMTP id 5a478bee46e88-38a53e31837mr2041820eec.2.1797393819721;
        Tue, 15 Dec 2026 20:03:39 -0800 (PST)
Received: from Desktop ([182.161.246.158])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a65e3bsm8722314eec.25.2026.12.15.20.03.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 20:03:39 -0800 (PST)
From: JunYoung Lee <ljyoung04@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	JunYoung Lee <ljyoung04@gmail.com>
Subject: [PATCH v4 1/3] perf/core: Don't report a kernel IP for exclude_kernel events
Date: Wed, 16 Dec 2026 13:03:30 +0900
Message-ID: <20261216040332.7195-2-ljyoung04@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216040332.7195-1-ljyoung04@gmail.com>
References: <20261216040332.7195-1-ljyoung04@gmail.com>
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

perf_instruction_pointer() hides the IP of an exclude_kernel event only
when the sample was not taken in user mode. A user mode IP can still be
a kernel address. On x86, a data breakpoint on the memory operand of an
indirect "jmp *mem" traps after the jump, so the user mode trap frame
holds the kernel jump target.

PERF_SAMPLE_CODE_PAGE_SIZE then reports the page size at that kernel
address. Where the page tables of a process also map the kernel, as on
x86, this lets an unprivileged user find the kernel image and the direct
map despite KASLR.

For exclude_kernel events, also return 0 for a user mode IP at or above
TASK_SIZE_MAX. IPs in the gate area (the x86-64 vsyscall page, the ARM
kuser helpers page) are kept: they are above TASK_SIZE_MAX, but they are
valid user IPs.

Samples taken through the guest callbacks are not changed here. The next
patch deals with them.

The problem was found with the help of an AI coding assistant (Claude).

Fixes: 995f088efebe ("perf/core: Add support for PERF_SAMPLE_CODE_PAGE_SIZE")
Signed-off-by: JunYoung Lee <ljyoung04@gmail.com>
Cc: stable@vger.kernel.org
---
Changes in v4 (all from the Sashiko AI review of v3):
- Leave guest samples alone. v3 compared guest IPs with the host
  TASK_SIZE_MAX; their page size is now handled in the new patch 2/3.
- Read the IP only after the exclude_kernel and user mode checks, as
  before this patch.
- Keep IPs in the gate area.

Changes in v3:
- Apply the check to guest IPs too (dropped again in v4).

Changes in v2:
- Filter the kernel IP in perf_instruction_pointer() instead of in
  perf_get_page_size() (Peter).
- Move the bad pmd fix to its own patch (Peter).
- Shorten the changelog.

Tested on v7.4-rc7 (0c2bc7e77f8a), x86-64, KASLR on, in a KVM guest on
an AMD host, perf_event_paranoid=2:
- uid 65534: kernel addresses give ip=0 and code_page_size=0, and a scan
  of the kernel image and direct map windows finds nothing. User
  addresses and cpu-clock samples (all user IPs, 4K) are unchanged.
  The vsyscall page (vsyscall=xonly) keeps its IP, with
  code_page_size=0.
- root with exclude_kernel=0: _stext still reports its IP and 2M.

kernel/events/core.o builds without new warnings (W=1) for x86_64
(gcc 13.3) and, with clang 19, for i386, arm64, arm (multi_v7 with and
without LPAE, and a nommu config), powerpc (32 and 64 bit), riscv (64
bit and nommu), s390, loongarch, mips (32 and 64 bit) and hexagon.

Not tested at run time: anything but x86-64. The ARM kuser helpers case
was checked by reading the code only.

An exclude_kernel event pays one more compare for each user mode
sample. Other events are not affected.

The jump target still shows up in PERF_SAMPLE_REGS_USER and in user
callchains. User space chose that value, and nothing looks it up in the
page tables.

Stable trees before v6.13 do not have the generic
perf_instruction_pointer() and need the same check where
perf_prepare_sample() sets data->ip.

A reproducer is available on request.

 kernel/events/core.c | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 0b015a868..6212f9b88 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -7893,6 +7893,8 @@ unsigned long perf_misc_flags(struct perf_event *event,
 unsigned long perf_instruction_pointer(struct perf_event *event,
 				       struct pt_regs *regs)
 {
+	unsigned long ip;
+
 	/*
 	 * Hardware skid can lead to a scenario where a PMI is
 	 * delivered after the CPU has already entered kernel mode.
@@ -7905,8 +7907,23 @@ unsigned long perf_instruction_pointer(struct perf_event *event,
 			0 : perf_guest_get_ip();
 	}
 
-	return event->attr.exclude_kernel && !user_mode(regs) ?
-		0 : perf_arch_instruction_pointer(regs);
+	if (!event->attr.exclude_kernel)
+		return perf_arch_instruction_pointer(regs);
+
+	if (!user_mode(regs))
+		return 0;
+
+	/*
+	 * A user mode IP can still be a kernel address, for example
+	 * when a debug trap is taken right after a jump to a kernel
+	 * address.  Hide that as well.  Only the gate area has valid
+	 * user IPs at or above TASK_SIZE_MAX.
+	 */
+	ip = perf_arch_instruction_pointer(regs);
+	if (ip >= TASK_SIZE_MAX && !in_gate_area_no_mm(ip))
+		return 0;
+
+	return ip;
 }
 
 u64 __weak perf_reg_value(struct pt_regs *regs, int idx)

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.56.1
