Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797308279;
	b=F7bQ521v4RtYqAGtCQ6Kw/4XhaKj8LuYspmtF/lyy8hTlpETLRz6i+jCqZjCHKFKnFGk
	 T2kBdhjHeAJZT28GFmCSPzctDnqUHGBkQYY4197pYKfuqpKzEtTIEN2jHOGhyDnAFzyZH
	 Z562xRWf4OL5dVSeaUZNxDDVr2XR2a5bE+b9uhm9LeJHyh9dISTx1tMsIRs9/P7FGK6Yv
	 VEpqFW7ZyrFw7ZhVEnnRLPp83LzAvH1jSMCuiDnpIQ95/MvnVmhKRXm6sjAUpTEadGiRo
	 qgzMYMLlPbZ/6lZdP3s1b3FLmTGiHCOmqFo/4u8b3vwh7fYjE0bGsXVsPR83RULQZhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:MIME-Version:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=Es0M4X+2xb3IljhAXbH2gOdKhxc4XkmPsi2w1YZNIO8=;
	b=WS8VW0zG8ZO8+o5k60Ba2374aT0e+GRXXXL0fBj3DPRwYYBhyZ28QL/q+jlDNKWw6Ana
	 slJqdEEMmopA+ZVVV8LatE3iSJ+0LxafmuQI4wB3yXqL5Mj3HWqAzR06qfZB2Z18jBIA9
	 XpgDexVe1EYklf/0liBnrNE9K3UA7s2RlNOSrkalq7mzkieLxFgEhhtYt5gfRLeAKQDGf
	 DYhygrpi5mhIPe/YbPBOa03A0jNvIPSAzowN6puPiH5GA2bKFclEKHJa0a+N1E2HsXCav
	 Aumtpv1seW+ug1xt57nuQFuJCGmBEE9HqdkFANOjEdpbpfXVMQAGvX6WCKYttS+WEuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZcmRK3Rq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68A48606A321
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 04:17:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68A48606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZcmRK3Rq
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b589050416so483411c88.0
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 20:17:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797308278; cv=none;
        d=google.com; s=arc-20260327;
        b=OiCt3AnoGgPMqCmEoW7mEIYrZdwpRCZz9Ni0TBi3klFY91h23nhw+ZeTqbKXUjOELq
         HupSjG+N3tJwFZtySISmLxIJcWjKkUCJeOdu1PKj3jWRXMIPWHMSJaf+rA2FOWMTvxHL
         8eqpjrgsB/CcmgC7TRB2Figjj6nHQjBm8It9JPvoZh6Np9S7v14lgbwG3P9viw6CgeWJ
         BjWA52T2J0eHp4PWbWECDBjAHE5XiPGTJoLoX94E/4QUsUyL2lQI3aBOY7RZrie2ksXf
         vS8WA+sVY59j27T4jY/qvmQqenWwLDBcna3hdKnmKUcYromVtCNPqw1WUJBWweFuWSm+
         mMXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=Es0M4X+2xb3IljhAXbH2gOdKhxc4XkmPsi2w1YZNIO8=;
        fh=V/Vk1NKWO52Z9DvSiF4x8AVUAmvureTJOpDYAhf3Wp0=;
        b=I7+W7lZT3Bu64g6hAMTVi/4MhQ5ulCCzljcOCpkTJMaVj5yTqv3x2+JwX5kNGbi8B6
         di0AOnzNMnZFJiTdKxbB1AGr51J+Fi0Nx+A/+BqONAH5oLvxBmPVE0v7mczqYZe6AViC
         /vS0nABCbaBhAY5fxFLKw0GHboEH9iYQWLAP36FfdrtX6n3do3CezJs27TCevkxEnYBP
         mJ7KbFVUQmnEr8XdbMSzB9uOxEoW7UxnXMRzU1Ghu4O4P8jaQ5UshjxyUJHqHKrinihS
         SBKt4R9ikvqbQMlgRvjaswOj5YAiToSs235qP46t4HCcMs8Dz8XgY+Eb31SbG5tzm1Cx
         ir9Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797308278; x=1797913078; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Es0M4X+2xb3IljhAXbH2gOdKhxc4XkmPsi2w1YZNIO8=;
        b=ZcmRK3Rqp3XRvzLtAj8bLNV9GgiL3gcIfusBkUtiQoc5uhjOm/GS2xV2p/Yl2LQcwt
         p32R2XLLAIB8lJGKKUElp71XPQgqWwJpqlbsMHuS0CScsZ8si+PhnTNPGL8gwH1dUhht
         lcIc8zL7g4fKGVxbJ1gHki1Xwdlwl2Ief2oGYErmM6x6G9G4QoNx0OUWdAbnv/cK4zlC
         xCrHjNSCxxxCCIBviK55FKlHScedt5n7Tuw9zKL3VXr0tK/8JHfCSaZv8pcorCM32zKv
         T0N20iOR9SNWDT1aUHngNMcSsTS6C859I01MEAMxHTmgx0ayGGqcBx5QUN0p0ngABmEm
         r1wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797308278; x=1797913078;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Es0M4X+2xb3IljhAXbH2gOdKhxc4XkmPsi2w1YZNIO8=;
        b=EF4JS0BxpEGKXz5n68yyD1arzm5SY8/vigFLCaofTW1k/byxWdlTtJKeKKS+qnYUbL
         amqRmRRTuqM7X+Kb8mUsG6DuGaBphjsJfxTIcoagjjjYH039aKsyXYOkuCR6bf95ks7G
         IlwyJegcdi4mXbaoaNZoTYktLEAFmW0/SaculNu2VkeIw/X/sPApeN2hnHf6Yzz6fPew
         V004ii877qcM7/zNN6n/P1Upwn2PmFECEjeuQGOPevPeoLqotCvKLkRFeNb0MPMMc3U2
         UFS8+te4e8ZVj0q6ZLz5KEZAtkrTRL9pamN12AoFvIzZ4p7RJVQqc8T488TScwUK2ziV
         nKIw==
X-Gm-Message-State: APuU4Z8U9GOxup7YF4lLCnH9p5eva4fZHmh8XspGcD5zrzt3X1ABGgPw
	ZHtD6CXJgacJnhg4jb9EHaRY7r87r3wKxHob611K/ODuZh5Jyob8xSEJcCKwUrLDWWNILG3ZAJe
	AYsZkE1UbJ8i6IPawJdJyHTauwEa/bX26ZnXE3ak=
X-Gm-Gg: AZFdTZddaEcoeiLFwCE71m4eyefdqyxXztyEo14RH02aMlY+/l6ZMfKbDiweUFmaKV+
	PCPO9w1JOFWO26XeEpDLU3wL94G0X8EylwOklY5QY7lEIiwd1mcoIHjzzNMSPT+0poam3GJigO9
	ybpwxz4kuIU5aTKa3ICqU1wpuq5fVMfcJNsACwu7KsrWff+gm0kln3k0ToUTRr7uVJBhVys6Foy
	GG+pNen3QG39WvHFCNqaOpkCLn5zubkSugFiDCUGxqMgqk8HJ4Z+xQa69r3mgCPN+t8m8XW3bXN
	sKuyhZMRVU95jtUOmokwGGfL4owmv+vwWBdV65Do0cM6iwhH11961nucigXB4nG3lS6n7lGg+YL
	O/BR8OKG1J0N1kwu0gNVCntWsDIJyLfeiyHlbQjHYxRriAJSZn5nWJlmJqCeftX9i+W5w5f7tXB
	iNFUkr
X-Received: by 2002:a05:701a:cc9c:10b0:1b5:8f84:57c1 with SMTP id
 a92af1059eb24-1b62532bdaamr6184022c88.21.1797308278435; Mon, 14 Dec 2026
 20:17:58 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 14 Dec 2026 20:17:57 -0800
From: Uphold Justice <justiceupholdyqm@gmail.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 20:17:57 -0800
X-Gm-Features: Aa3M54p8H1EbLFPxFIEixtMxGTZMhsEzdUiF0y2dmqyhteg0RaoJG5cHwSzm5xc
Message-ID: <CA+TLk-7HHEkMC1cb05PdU0cz+qaxKWZhk4WoNCgeCBFhHeiCzw@mail.gmail.com>
Subject: [PATCH] perf/core: drop oversized PERF_SAMPLE_RAW records
To: linux-perf-users@vger.kernel.org
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	linux-kernel@vger.kernel.org, bpf@vger.kernel.org, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Martin KaFai Lau <martin.lau@linux.dev>, 
	Yonghong Song <yonghong.song@linux.dev>
Content-Type: text/plain; charset="UTF-8"

perf_event_header.size is a 16-bit field, but the size of a
PERF_SAMPLE_RAW record is added to data->dyn_size without checking
that the total still fits.  perf_prepare_header() truncates the size
when it stores it in the header, while perf_output_sample() writes
the full raw payload into the ring buffer.  The record no longer
matches its header: the ring buffer is advanced by the truncated
size and userspace consumers parse the payload as subsequent bogus
records.

In-tree, the raw payload only gets arbitrarily large through the BPF
perf_event_output() helper.  Its size argument is bounded by the
verifier to the memory region it points at, but not by the perf
sample size, so a BPF program with a large map value can overflow the
16-bit size.

Reject raw records larger than PERF_MAX_TRACE_SIZE in the helper.
Tracepoint raw records already use that limit, and the remaining
sample fields are either bounded or clamped against the header size,
so the sample stays representable.

As a safety net for raw records saved by other paths, drop an
already-saved raw payload when the sample would overflow the 16-bit
size.  This has to happen before the stack and AUX sample sizes are
computed, since those are clamped against the current header size.
The record is emitted with an empty raw field.

Fixes: a43eec304259 ("bpf: introduce bpf_perf_event_output() helper")
Assisted-by: LLM
Signed-off-by: Hanyang Zhou <JusticeUphold@gmail.com>
---
The overflow was reproduced on 5.15.0-198 with a CAP_BPF/CAP_PERFMON
program; the affected code paths are unchanged in current tip.  This
patch is compile-tested on v7.3.9: kernel/events/core.o and
kernel/trace/bpf_trace.o build cleanly with it applied.

The helper size limit is a behaviour change: a raw record larger than
PERF_MAX_TRACE_SIZE now fails with -E2BIG.  This matches the limit
enforced by perf_trace_buf_alloc() for tracepoint raw data, and can
be changed to a dedicated PERF_MAX_RAW_SIZE if you prefer.

Hanyang Zhou
diff --git a/include/linux/perf_event.h b/include/linux/perf_event.h
--- a/include/linux/perf_event.h
+++ b/include/linux/perf_event.h
@@ -1421,6 +1421,20 @@
 	data->sample_flags |= PERF_SAMPLE_RAW;
 }

+static inline void perf_sample_clear_raw_data(struct perf_sample_data *data)
+{
+	struct perf_raw_record *raw = data->raw;
+	u64 size;
+
+	if (!raw)
+		return;
+
+	size = round_up((u64)raw->size + sizeof(u32), sizeof(u64));
+	data->dyn_size -= size;
+	data->dyn_size += sizeof(u64); /* empty raw record */
+	data->raw = NULL;
+}
+
 static inline bool has_branch_stack(struct perf_event *event)
 {
 	return event->attr.sample_type & PERF_SAMPLE_BRANCH_STACK;
diff --git a/kernel/events/core.c b/kernel/events/core.c
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -8839,6 +8839,20 @@
 	return size;
 }

+static __always_inline void
+perf_sample_check_size(struct perf_event *event, struct perf_sample_data *data)
+{
+	if (unlikely(perf_sample_data_size(data, event) > U16_MAX)) {
+		perf_sample_clear_raw_data(data);
+		/*
+		 * If this still overflows, some other sample type has
+		 * exceeded the remaining space; the stack and AUX limits
+		 * should have prevented that.
+		 */
+		WARN_ON_ONCE(perf_sample_data_size(data, event) > U16_MAX);
+	}
+}
+
 void perf_prepare_sample(struct perf_sample_data *data,
 			 struct perf_event *event,
 			 struct pt_regs *regs)
@@ -8862,6 +8876,7 @@
 	if (filtered_sample_type == 0) {
 		/* Make sure it has the correct data->type for output */
 		data->type = event->attr.sample_type;
+		perf_sample_check_size(event, data);
 		return;
 	}

@@ -8881,6 +8896,13 @@
 		data->sample_flags |= PERF_SAMPLE_RAW;
 	}

+	/*
+	 * A raw record saved by the PMU (or BPF) can be large enough to
+	 * overflow the 16-bit header::size.  Drop it before the stack and
+	 * AUX sizes are computed from the header size.
+	 */
+	perf_sample_check_size(event, data);
+
 	if (filtered_sample_type & PERF_SAMPLE_BRANCH_STACK) {
 		data->br_stack = NULL;
 		data->dyn_size += sizeof(u64);
diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -699,6 +699,9 @@
 	struct perf_sample_data *sd;
 	int nest_level, err;

+	if (unlikely(size > PERF_MAX_TRACE_SIZE))
+		return -E2BIG;
+
 	preempt_disable();
 	sds = this_cpu_ptr(&bpf_trace_sds);
 	nest_level = this_cpu_inc_return(bpf_trace_nest_level);
