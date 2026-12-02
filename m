Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796194951;
	b=ruVSHl1qk1PWRE9Syl2TCbQPtL1DMZ+YQUiCiKgVzdfyLfOu/oIRJfTGCCFvBPmtNwTR
	 1t19lqkvDzPM6T4XwA8gC78BK7uLQw8OWdV4jRfnZDDAicGWDFbKup/b8/8rVUsK2hQSe
	 JJQYY4wc5G2ZFc5sgqPnhEA5f3itkCyz6o979Ud1c4aXcfvTMqwa7I2Ns0xERxrNDDI28
	 mHkysKG7F+eXpYw9JBZ5wcb5U5FimIMGT1zm6AMBhWaSdZxZhXeUYtgcIuetAEFz+esPs
	 jbAZiMpkgEgJbDoVY0evsNR37VRd8rV1fjhU93fz6RV6cjpg+xJV7xW3nM+W5mrGlAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796194951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IMQKgMzK5koXpzwpAGfuvI2X9uFekTM0Brh0o9wzQHI=;
	b=F9HbAJS0U4DJcAF+qDaxQ91lDVuHcjf4QYe9XlBeBzuU9RbQuLd0g94X1Rwb0AG47gi5
	 D8mu6S6yyyqpho6aLAaWcdy4BzX3hsIwUtIVcPZmgqy8wUPB9K+PPnFuaoE9VcMF0RmL5
	 tn32FFFHxHaEPcizaPq39/vBtcK1X4FE0wFNYbWcM2cYcbdWHyIm/awun+f0HmYypfeOC
	 dgNzbcK0NATPL/sxyX7FflHD4WmhCRf1FnR+mS/MELzGFdXsDE1cj3M15mcgpAHSkQHhU
	 AfrfLZnwzVKgF2kEtTOoPF+zEUZLmMZT9dYMfZOvRgcGcHHUannn8HL7gUIBSCHQraA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=foOeUa+g;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4292A606A31A
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 07:02:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4292A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=foOeUa+g
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38699cf08dfso17735848eec.1
        for <linux-perf-users@vger.kernel.org>; Tue, 01 Dec 2026 23:02:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796194949; x=1796799749; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IMQKgMzK5koXpzwpAGfuvI2X9uFekTM0Brh0o9wzQHI=;
        b=foOeUa+g5vQwGBr7tnA3qsWsh/jQpuA2kyta/b2cZ3fyzVTECeYLa2boxMAPQWQzkt
         du5vQ5zk5mz7hxXTaUho+5au4XMCErXq71j3Jd4dE+nA8wE4uQYGxo/4WBpVSfigzWKC
         38fKZF+jwbXJWM3v3QCD+DMsQqkXeM53bKI5ZhI9oPlzPMJxeTjonXLf+Yqzv2PWGPrO
         JvyE/APpIy+JGABbvN0E51HQVeyuWzzP/ZtAeXh5B72drJS846bhAVpQu12SDcDdVTaY
         s2KFtmpednTBxyEUgn+mzCtCVgr3R/IwLlQ5SgbyC9z10sVs7DuxNnRBmL0qd0nuWum9
         ID0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796194949; x=1796799749;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IMQKgMzK5koXpzwpAGfuvI2X9uFekTM0Brh0o9wzQHI=;
        b=Vt/sGM/eDQT1vP06iEM93r3fc0/RzNdHAtThD9PDDhyjYq6OMFL9C+/47cl4AMVqi7
         zvPNTf4BL7aryQqGT2w2G5ShlHMCMeNCLFsLCxLTpLsjgscGol58QGKPYHxZCSGQVVpP
         TWOmp99BztTSaaRpsIZwrgOwXEPqoTHRIY0yOjB8mJcMHogYrzvDBNhiWg80yzwek5T3
         xGhTaw32PwEC+9j0C9lQBkVCvHSlEk55NMxFHqO7b6JT15pHLbw27hQYP+SPjNFg4WNP
         ymmjKVPS2+RU1jaXur4vt+SskWeOWWtVc1UZk5r01aTnqz7d3aN1i5diYGZf7T0nCPZT
         tDSg==
X-Forwarded-Encrypted: i=1; AL+hErF/m3tSYBbfioT5/YuYxLFUxyL5TSMmp9nTeR+ERhaDzfWhOXlfSmryjKKHhbH0pCTZDAei1efNXryNHlHME++W@vger.kernel.org
X-Gm-Message-State: APuU4Z9j+HFfaMDP3HfRwtfxTt6KDGh4y0BbSGFRjyct1XEhLwAXaKYe
	RGuhWjij7hDZNGjw/Q1Ejdh4RnTBoU0PgSZkXbJhmrT/9WQPUb7sDNz6TpoJnPCQsS4=
X-Gm-Gg: AZFdTZdYIFx6ahI53RH5/JLn3vG3qSFvR/gkv81mPUe+sfHdlidsWXXI9IKXvGBKqER
	flEJ/0wc/xE0P7rN/PiC5/SiSsgu1nYnyfchgnTObvEoYgQC2XM+Y4Hc3taw5CrdefOGpKHFr/X
	xazb9JP+EY/QcBV37ArlAUPGTjNtrBTSvYiTBV7W1aicCzh9qQFIYqMbI33SOxwRQYW4TljY5EF
	p+rxYRbpxKA+dXarC4S1mw8so+Xtgf51QKTYk08UasOS2bnORVWUs6VaG2wYy3taPbvI/TwhiOX
	Mhf5i9VVFWGi2xuGn34jy8xOWPicyRSIV5sMtUYzXutfo5oLoGvQnlSMBp4cMAngmdU4IVdTNEi
	tV9+FUAmCps305YvjJZ9celpT/RITHKMRxgHislSr36+tZ09E63GzyvciTDGLgvJoIXxxENJuat
	f42vLhGke2/Xifn7u7Pw8mX69EouRqqbTbnEMvOA8DSUyQmSi3SKigu85USFbuea7zjYw7dkPko
	kqZrpSFyHBhwQMtLcIC2Xjz56plgTyd1gzE391Eminh/07HCx9/m+WBqkJhgWxMDgArijgz/kEx
	+/ngPbHI/haC+l7z0vlGx1DQgLWzVXfyIu0qMhyo0lxLzma35MDpgUfXembjMUA1xodLeToJaLV
	AgBDbMw==
X-Received: by 2002:a05:7300:7c08:b0:384:3123:a0cb with SMTP id 5a478bee46e88-3856ff5b880mr59838862eec.27.1796194949042;
        Tue, 01 Dec 2026 23:02:29 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([122.224.103.72])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566fdce48sm122961153eec.14.2026.12.01.23.02.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 23:02:28 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	himanshu.chauhan@oss.qualcomm.com,
	conor@kernel.org,
	anup.patel@oss.qualcomm.com
Cc: clement.leger@linux.dev,
	cuiyunhui@bytedance.com,
	atish.patra@linux.dev,
	peterz@infradead.org,
	mingo@redhat.com,
	acme@kernel.org,
	namhyung@kernel.org,
	mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com,
	jolsa@kernel.org,
	irogers@google.com,
	adrian.hunter@intel.com,
	james.clark@linaro.org,
	will@kernel.org,
	tglx@kernel.org,
	corbet@lwn.net,
	rdunlap@infradead.org,
	shuah@kernel.org,
	yuanzhu@bytedance.com,
	yang.susheng@zte.com.cn,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	zhangzhanpeng.jasper@bytedance.com
Subject: [PATCH v14 05/10] riscv: mm: avoid enabling interrupts for nofault page faults
Date: Wed,  2 Dec 2026 15:00:09 +0800
Message-ID: <20261202070003.42491-17-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261202070003.42491-12-zhangzhanpeng.jasper@bytedance.com>
References: <20261202070003.42491-12-zhangzhanpeng.jasper@bytedance.com>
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

RISC-V enables interrupts in handle_page_fault() before checking whether
the fault occurred with fault handling disabled. A nofault access from an
atomic context can therefore run tracepoints and open an interrupt window
before reaching the exception-table fixup.

Handle an exception-table entry before entering the generic fault path when
fault handling is disabled. Also keep interrupts disabled until such a
fault has been resolved.

On 32-bit RISC-V the vmalloc mapping must still be synchronised into the
current page table before that fixup runs: otherwise a nofault access to a
not-yet-synced vmalloc address would take the exception-table fixup and
fail spuriously instead of being resolved. Order the vmalloc
synchronisation ahead of the nofault fixup. That synchronisation only
copies an already-established kernel mapping, takes no locks and waits for
no I/O, so it is safe in the nofault path; if the mapping does not exist it
falls through to the existing no_context() error handling. This early
return skips the page-fault tracepoints, as before.

This makes RISC-V consistent with the expectation that an in-atomic
nofault access does not enter the normal fault-handling path. It also
removes one source of re-entry when perf sampling is delivered through an
SBI Supervisor Software Event (SSE).

Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 arch/riscv/mm/fault.c | 32 ++++++++++++++++++++++++--------
 1 file changed, 24 insertions(+), 8 deletions(-)

diff --git a/arch/riscv/mm/fault.c b/arch/riscv/mm/fault.c
index 04ed6f8acae4..3934248f7a27 100644
--- a/arch/riscv/mm/fault.c
+++ b/arch/riscv/mm/fault.c
@@ -294,19 +294,23 @@ void handle_page_fault(struct pt_regs *regs)
 	if (kprobe_page_fault(regs, cause))
 		return;
 
-	if (user_mode(regs))
-		trace_page_fault_user(addr, regs, cause);
-	else
-		trace_page_fault_kernel(addr, regs, cause);
-
 	/*
 	 * Fault-in kernel-space virtual memory on-demand.
 	 * The 'reference' page table is init_mm.pgd.
 	 *
+	 * This only synchronises an already-established kernel vmalloc mapping
+	 * into the current page table; it neither allocates memory nor waits for
+	 * I/O, so it is safe in the nofault path. It must run before the
+	 * exception-table fixup below: otherwise a nofault access to a
+	 * not-yet-synced vmalloc address would take the fixup and fail
+	 * spuriously instead of being resolved. If the mapping does not exist,
+	 * vmalloc_fault() falls through to no_context() error handling.
+	 *
 	 * NOTE! We MUST NOT take any locks for this case. We may
 	 * be in an interrupt or a critical region, and should
 	 * only copy the information from the master page table,
-	 * nothing more.
+	 * nothing more. This path returns early and therefore skips the
+	 * trace_page_fault_*() tracepoints below.
 	 */
 	if ((!IS_ENABLED(CONFIG_MMU) || !IS_ENABLED(CONFIG_64BIT)) &&
 	    unlikely(addr >= VMALLOC_START && addr < VMALLOC_END)) {
@@ -314,8 +318,20 @@ void handle_page_fault(struct pt_regs *regs)
 		return;
 	}
 
-	/* Enable interrupts if they were enabled in the parent context. */
-	if (!regs_irqs_disabled(regs))
+	/*
+	 * Nofault accesses must be resolved through the exception table before
+	 * entering the generic fault path or enabling interrupts.
+	 */
+	if (unlikely(faulthandler_disabled()) && fixup_exception(regs))
+		return;
+
+	if (user_mode(regs))
+		trace_page_fault_user(addr, regs, cause);
+	else
+		trace_page_fault_kernel(addr, regs, cause);
+
+	/* Do not open an interrupt window before a nofault fixup completes. */
+	if (!regs_irqs_disabled(regs) && !faulthandler_disabled())
 		local_irq_enable();
 
 	/*
-- 
2.50.1 (Apple Git-155)

