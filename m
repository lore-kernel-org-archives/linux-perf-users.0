Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797306369;
	b=BwMCNui6SkzA4i+//AotmXhpfxA0hwEMdzt7mtW0vE08nhHkwt6CpoliT9ukfdOQXUzd
	 EUChO9mS6BxjjXfgr1ZkVeVYuJkTaPoTMqgK32WyB3gwRjvFZUMmG4imlz9SRKG/ctvWs
	 hKFSRne8lHR4bpyNcSKZGmbSPKIC5zAWyMlPDHB1vnm8Jl5/wUDGkJF+JFIX4DJ54gIk0
	 /njg2wQ6AZOK0CTD5Smzp4bvMoS9jWB+fy8L8Q74gzXtKaw5M3F3VHBk5bVUjE7EPDj2n
	 8k1NN1wK4pqJdk0omnsYMy4e45zQXwIXFWu+TZj/mcJBYOUb+mk5l87sw5k9NrlNelA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797306369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2HF3q5L0lTfXpnu3SLBbxojhXDbALCnY7WPsiOxgaEc=;
	b=yTsTUNc9Ajb/tXiCQRt9ah3rIdntY9oGmVheX8tr6D0ZE0tKbGKlKT6vB3OSeevcM2si
	 cApmjovTXVggQgbNAzzAGsDZrFDU5pqmUG9EJEsQ9xe1AkooOTYtT7GSGdXdGIMbEXmaA
	 N3ScSFTZG8gXc7XkxiaKNDV0IQLP4jAQpThLSPYjImz8csS4OvldM/XI12XDvcl9CkUjZ
	 dzw0qrXcRNVcEPJd3OUlYR3UQhK5J+860TGSwWGF+S+N+Gx52BAcEgNvLujdq8kALy+fu
	 5XvSJyADHOBEvZVfjp+kOS+IR8b7y1tJmt/07ESZuBSzlB+eTsA96EFJn2fkoLHkpxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FQA2XW6U;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BADE1606A31F
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 03:46:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BADE1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FQA2XW6U
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3282db206d3so661735eec.0
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 19:46:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797306368; x=1797911168; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2HF3q5L0lTfXpnu3SLBbxojhXDbALCnY7WPsiOxgaEc=;
        b=FQA2XW6Um+CmJURdYptQi/cVxeC/yovufEfPot1YuN9/LoZg0+PM7K5aFtfx54reed
         +CC4sbmxlA8fLwnlHumJN2rnIzNUeQsk1Dwt5lSe550HjOlOzlENRaxVg0+cD8clF9vN
         cBHUSGqBXYf2CcLZtLjuiERmRpT8XMKRurCsNREkh2y4qRd+bNWhmqXYL8vLvoarwXW6
         PxUFXWfvj+uA7AiLPZCqvSIGP00yw1SeqPnTCqDHnaGFRNX0m7HtpHuJ9lBRfTUOVnLn
         D3w9/TtHr6MBZ5exGi7s3H5XDhNC/vRjooIkxa79tHaMmwbNidymnyc4aoD2m1ZLT0Yr
         KnHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797306368; x=1797911168;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2HF3q5L0lTfXpnu3SLBbxojhXDbALCnY7WPsiOxgaEc=;
        b=UueBcSkFLIXSiRXxdCY3F6OPv9fCOXG7Snyo0ARd6Cez5SsuUHOZxVq5wUxdr3f/GH
         Of7ptiw2kRX0cXVAxXJ5ZKN89KMUmDOy8IdqnzZ8ZKpZdkmt+ULdfnsL+HRKZjeyqnmY
         G45nxgehGg/pnLuyYYOVx9hwHl/5HaVNL/eHC1V4Br2sHZLgJ7/Rx+7T/JbQ7r5OJsnw
         jVGKAySw/RgKTvDgZ9tggxou8c/RXe6onRVJofFgLZdSFxlrTjOdCiG4VKvylKTzW5u3
         y7OgfbHFu2wklDquKa7nUL5EiLFwHtBD3AkMqB/h3eAUvZxkVPGbcDCC8pInLk4LFvuv
         hVRQ==
X-Forwarded-Encrypted: i=1; AL+hErE6W7tQciRxT74HkRLWuaii1EVDgCQwQyuFRvbO7FfoYqIalvUDWkntIGO9lfoTT7g4Z03ZjbLfK71p7Hz8wlny@vger.kernel.org
X-Gm-Message-State: AB4q+uEvbm6TDaE4vPM61LFdwhyVopvjLE6VVbPKR1lO4Cr0sbKeLLVj
	1j4ciNqtYtxx3CAo07JEtVbWEgtn62zjlJOxGTDD2mcW90LKDNuI5jFi
X-Gm-Gg: AZFdTZfPf3Sr34tSLHySfWcwauJBW3BrQYbPky89bMdWROH/TbAAgZeoOQX6WIlep3A
	wP+r3hL3FlRgy2sHQ2NSH3wZ2/hjKCvOOD6neVlrzNwKepgWQ2L/PJXtZ2l/rlYw0eZRah2/9iE
	3R23oQ9XnRkgRR2HSo54BgeSTsQKqyb5pGWXvLNIJ4LamM0Ek1qOsxkcSnjYkXsbpiloqojGD0q
	dKKgqT4IEvqjQDkmav/3ss+OcXOOWGmHQsclErl73kGy+e4CnvnuGAhli9zRA2kArOub6I2GNYh
	jxsyp0x41NriD7ZNevgAOg8uw7HeOuV2JbeT2m9CekDH1VKrW0OTGE6hhod9k0XOH5G9OHEbBhc
	ObIMBMlaJOXhOUpwJDCLBLGv3JCXq3pI+uswgO5+5cvpSeFxRWyJEqesspK2xPW92x6KUYfRHc8
	uXgj55JZT1uR5z0YIAoEmi9NmWymXoIwLzpcj74Gb0bnYGFBDyO/uOptrQQlC6rjiYdeaoNqWbC
	MR3SbfAXiZijMJiAzA0HiTFfnsPIJ9QS1mkLhI2sm6bBHTfSkGCYcDiSR4dRBLc5oTFS5xYnWWY
	pciOO0mHqWZ5QlA4jH8DCkvKmj6uNpwjxyh0/0kjYL1+tyxRCLRY0/XI3hdj+7cIb9N/lCsWLZL
	O9RvbSvNhxYptiZTn8T2pskmA5l2x2ZxJasHZXGCNWJpm6Q0cvpDyDmEPF1pm4k3PMiJJg7cNq9
	g0Q/iHLNN8mAY4bWU2VJU/lmk2PxFbSYbX1ic28BZjK6Z+STA=
X-Received: by 2002:a05:7300:114f:10b0:38a:3963:e636 with SMTP id 5a478bee46e88-38a3963e6e0mr1705223eec.9.1797306367622;
        Mon, 14 Dec 2026 19:46:07 -0800 (PST)
Received: from localhost.localdomain (ec2-52-221-251-137.ap-southeast-1.compute.amazonaws.com. [52.221.251.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a003basm1468942eec.14.2026.12.14.19.45.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 19:46:07 -0800 (PST)
From: ZhengYuan Huang <gality369@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>
Cc: baijiaju1990@gmail.com,
	ZhengYuan Huang <gality369@gmail.com>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] perf/x86/intel/pt: Fix ToPA output offset for unaligned regions
Date: Tue, 15 Dec 2026 11:45:51 +0800
Message-ID: <20261215034551.2570984-1-gality369@gmail.com>
X-Mailer: git-send-email 2.43.0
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

[BUG]
On a host with fragmented memory, a non-snapshot intel_pt event with a
256MB AUX buffer, enabled and disabled a few hundred times a second,
now and then reports a 16ms window of 270806656 bytes of "new" trace,
more than the whole buffer. The reported range is zero pages that the
hardware never wrote; the buffer is then "full" and later starts fail
with PERF_AUX_FLAG_TRUNCATED until the consumer has moved aux_tail past
the phantom data. Kprobes on topa_insert_pages() and on the return of
pt_buffer_reset_offsets() over 36 buffers and 730k starts: all 14
buffers with a misaligned region had wrong starts, the 22 aligned ones
had none, and 1607 of 1639 TRUNCATED flags came within 2s of one.

[CAUSE]
pt_buffer_reset_offsets() programs the hardware to write at

	head & (pt_buffer_region_size(buf) - 1)

within the ToPA region that contains the AUX head, which assumes every
region starts at a multiple of its own size. The regions are the chunks
rb_alloc_aux() got from the page allocator: each chunk is first tried
at max_order and rb_alloc_aux_page() falls back to a smaller order only
for that chunk, so a buffer can be 2MB + 4MB + 4MB + ..., with the 4MB
regions starting at 2MB mod 4MB. In such a region the hardware starts
d = (region start % size) bytes away from head. pt_update_head(), which
computes the region start correctly, then reports the gap as data, or
takes a write pointer behind the old head for a wrap and advances
aux_head by almost the whole buffer.
Since commit 5768402fd9c6 ("perf/ring_buffer: Use high order allocations
for AUX buffers optimistically") this can happen on any CPU; before, it
could on CPUs without multiple-entry ToPA (PERF_PMU_CAP_AUX_NO_SG).

[FIX]
Compute the offset from the region's start in the buffer, the way
pt_update_head() already does, with a helper shared by both. Affected
kernels can work around the bug with a small aux_watermark (e.g. 64KB):
all chunks then have the same order and every region is aligned.

[REPRODUCE]
Fail the first order-10 allocation of the AUX buffer, e.g. with
CONFIG_FAIL_PAGE_ALLOC=y:

  cd /sys/kernel/debug/fail_page_alloc
  echo 10 > min-order; echo N > ignore-gfp-wait; echo Y > task-filter
  echo 100 > probability; echo 1 > interval; echo 1 > times
  sh -c 'echo 1 > /proc/self/make-it-fail; exec perf record \
      --per-thread -e intel_pt//u -m,16M -- ./sleeper 100'

where ./sleeper does 100 rounds of ~200k loop iterations and
usleep(100), so every sched-in restarts the trace. The 16MB buffer is
then 2MB + 3 x 4MB + 2MB and perf record writes 63 PERF_RECORD_AUX of
260MB in total (272.6MB perf.data), mostly zeroes that decode as PAD
packets; fixed, 104 records of 6.5MB (6.8MB perf.data).

Fixes: 52ca9ced3f70 ("perf/x86/intel/pt: Add Intel PT PMU driver")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: ZhengYuan Huang <gality369@gmail.com>
---

Notes:
    Testing: builds without warnings with W=1 (x86_64_defconfig and
    i386_defconfig, gcc 13.3), checkpatch --strict clean, applies to tip
    perf/core and perf/urgent as well. The reproducer and the kprobe
    scripts are available on request.

 arch/x86/events/intel/pt.c | 38 ++++++++++++++++++++++++++++++--------
 1 file changed, 30 insertions(+), 8 deletions(-)

diff --git a/arch/x86/events/intel/pt.c b/arch/x86/events/intel/pt.c
index 3782af40f0..bf148a585d 100644
--- a/arch/x86/events/intel/pt.c
+++ b/arch/x86/events/intel/pt.c
@@ -868,6 +868,28 @@ static void pt_buffer_advance(struct pt_buffer *buf)
 	}
 }
 
+/**
+ * pt_buffer_region_start() - obtain current output region's offset in buffer
+ * @buf:	PT buffer.
+ *
+ * Output regions are the chunks the AUX buffer was allocated in, and those
+ * can be of different sizes, so a region does not necessarily start at a
+ * multiple of its own size.
+ */
+static u64 pt_buffer_region_start(struct pt_buffer *buf)
+{
+	u64 topa_idx, start;
+
+	/* offset of the first region in this table from the beginning of buf */
+	start = buf->cur->offset;
+
+	/* offset of the current output region within this table */
+	for (topa_idx = 0; topa_idx < buf->cur_idx; topa_idx++)
+		start += TOPA_ENTRY_SIZE(buf->cur, topa_idx);
+
+	return start;
+}
+
 /**
  * pt_update_head() - calculate current offsets and sizes
  * @pt:		Per-cpu pt context.
@@ -878,7 +900,7 @@ static void pt_update_head(struct pt *pt)
 {
 	struct pt_buffer *buf = perf_get_aux(&pt->handle);
 	bool wrapped = buf->wrapped;
-	u64 topa_idx, base, old;
+	u64 base, old;
 
 	buf->wrapped = false;
 
@@ -887,12 +909,7 @@ static void pt_update_head(struct pt *pt)
 		return;
 	}
 
-	/* offset of the first region in this table from the beginning of buf */
-	base = buf->cur->offset + buf->output_off;
-
-	/* offset of the current output region within this table */
-	for (topa_idx = 0; topa_idx < buf->cur_idx; topa_idx++)
-		base += TOPA_ENTRY_SIZE(buf->cur, topa_idx);
+	base = pt_buffer_region_start(buf) + buf->output_off;
 
 	if (buf->snapshot) {
 		local_set(&buf->data_size, base);
@@ -1210,7 +1227,12 @@ static void pt_buffer_reset_offsets(struct pt_buffer *buf, unsigned long head)
 		cur_tp = topa_entry_to_page(te);
 		buf->cur = &cur_tp->topa;
 		buf->cur_idx = te - TOPA_ENTRY(buf->cur, 0);
-		buf->output_off = head & (pt_buffer_region_size(buf) - 1);
+		/*
+		 * Not head & (region size - 1): the region need not start at a
+		 * multiple of its size, see pt_buffer_region_start().
+		 */
+		buf->output_off = (head & ((buf->nr_pages << PAGE_SHIFT) - 1)) -
+				  pt_buffer_region_start(buf);
 	} else {
 		buf->output_off = head;
 	}
-- 
2.43.0

