Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339190;
	b=mthwlBH26sb+Y0TKm7fMlbNo1rPApTaKR/CNnBuPaTlSRYIHrecl5yM82+A3zEieKGin
	 CDzogBlAttpfUyMtprdUWEAn62FyaNy3UZehqzt/uOuiTOV42xFttduRGRmaxKQuO6u4I
	 adgKybHfAw19OtBVGoK1jfpf7kvKzikzLnEpriwNKIrSUg81u0mraRoZFDKyNDhEb9xDw
	 JiAuZoDhjSdIstq2E/dd2j7vt1GnR54m68G4uFJp9q516CIoUnD6uhzNWDgoYQsWzktTZ
	 RCBRkhd5AHaDj7NLdOJRUoYd+Rs00RMcu0DWEPS54La+ExnLBpdmUlgLjMUf5Vg+J0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YENFki41oftcBOrf4wYkWvo3mrxkgDdR5VQ3zrObOow=;
	b=bRdXakaJG7Ynp/CCOO4K+cH01KqdKjfP6v0XXYZ1cRKJEtnagtjJdabGwv4CFnD+giRV
	 JmTJqKVT63uxbL9X9setGJb7R9Nh1Nhtfs0D0mds9MCGvi/b8Sjgk1iHJQGc6S6Vi3QkE
	 fHfBhEzn8fB//pxNeydJV5E0bjY5v8eLMEBEvqDEeeT8jGZNxJzzpAbsMu70LFTxBYd4l
	 PslnLJcbxXfGHHEysHbTKXoY89L0D+QJIOhgSvkyW8bj1oIN5VcnUZHEP/ggSwI43/DIN
	 vx1FQ4P8MMyBvz+9BcaIkvv7EMow3do7ReWdTm152fisapgsRIJuJFufltq8kxWcwFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g9uaShDW;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED337606A321
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 12:53:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED337606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g9uaShDW
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f0621eec70so6640115ad.2
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 04:53:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797339189; x=1797943989; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YENFki41oftcBOrf4wYkWvo3mrxkgDdR5VQ3zrObOow=;
        b=g9uaShDW8S9aWxC/RVAJo2pE9C7/1/zaPO9hKpIn8AvZlTXNtqWNf+pJ6GP/OG2+79
         AnCLF5mYuJI2kjFODHS4m2iJOwIsMiXwUo0YwwtxtMngVgMuCLYl4XMp7KH17W50Y6RG
         8XmJYNUrfUVO8LyO7++oHIKi/Zul/l+GOUiFZNHs0N/fSp9na/uEETkoFY7HRITgFmxI
         4TCddSk+qfcJdlSciOEyToRfin48q/6/fNW9PMduoP0Fgw771m/iNi9NW3r6hPGAHgHf
         u/W06GOSYGaBLnLdVOuSAwIdmSTPkfvlIE8aaS9rpP96GsuuN98ZF6hHZ0/gw98Fp+T7
         uG7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339189; x=1797943989;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YENFki41oftcBOrf4wYkWvo3mrxkgDdR5VQ3zrObOow=;
        b=Zi1W1hZlRwt8NRQ/rRQjliLKSt6mUlX5Lm6JXPk0//Yj+g7Kxy3+gueq69wE7cYNex
         Qudb9mskqPDxXYSSTr+PRlYAsBLEtn6aZqH68xn1BK9egW4dwWP3TFWfc7PRwCK5ozb8
         BluueGkPErAAVHQhk96wJrY/wCWRqyYFZmWtZSoNDcY60yc/MBbSGe8KVjpWHR2xACYl
         9jG7m+17oVLwQzye1ARNt/zHsLgxAsiD1fXEHTq4beHdAJjCeAe5ourcvZHCO+OYmMYT
         g5m4ROKJuqzmdcrkmJLtS3yDup73wy8MRl1GRnYxvimItt0G0yWd/duQkUddA0STQmfR
         ETxg==
X-Forwarded-Encrypted: i=1; AL+hErFzQv2o9q63alQ3Nq7y+AKSMtAYGhrM4d05c6c10xhtd22QwCSGTugEfmAct6wv7lbaMH3Em23LOA/S+hDb9fiO@vger.kernel.org
X-Gm-Message-State: AB4q+uGLXL5zLKsciSmh+I438vwVelf7+lRVxcyFiBba0tP9G1ZByaRf
	J04br34QTXVyY15y708iMOUO0dkPjgGgCjjsfvA46Zx+9gXwHjqe/7T9
X-Gm-Gg: AZFdTZd1nmusjC8CqJo2jbgccBmUQt9EiTy8LlxmVsVx3GpdcVhbgTZBPY4MAVaGx58
	RXPi9tRYyqVqqMglmHhuqtbW+utPGu9LYMyauVCVyVMcxsGS5GSt8D5R593dS05jgvw8i8bcfDj
	HHz5auSVOA8qzr6a+N1BvziRe2xsMyNOR/ls4+787NV4oIfmuol0ZTPpy2dpQhoEQJYFiMZxOL1
	EcO0vGo3jKSV87q9pKoum6NezGrpgtcIyQP5HY4gVNDzcwDQa+v+n5CkGhARtDcih+BBWwDn1oQ
	LVrQURN0K44RmlPhZaUP7C9nLMcuajBiIOW62Rbw7B5z/0RqxlTuU9TVGarRV7W8G/L2s1veVE/
	A6OxEfoMjoyN/lP5AllCo951aAlJZ2RJcwoeiPFLb4lltJvya/fInUhIPJHRb/L0NQICN8U4hNN
	Ui+NNiD5Bq/Ns6kZR3GSmoe29jPmr3wTY2pPFR/aqAKYx4B6TOrWSkuhvAZwxZbHCWe10T46M4y
	ix6Qkq1XeQ5UTZGBv2OFl0g58PRyPkpZal3yKu7EuUFhWqp1ZmXJ8HZKn3Fu45loiD2ZdLTvSDt
	EkllSBStdfyHQvJW+F8fOoxPxQATAwl951r8a4HTZlZ1PbIL0U7W+YXV0slhzwmJuwVusODhX5e
	LNXGYI9SIqQXWRFoxsLeGjJAs7LQESoCiYu+iJLRSk80y6xyMCUati3KRWUJMGNVQA7GOsGFqEJ
	6kk/Gy0/ndBTBwVVychvwQcOQth45lVbVurDSOfEnCboY=
X-Received: by 2002:a17:903:28c:b0:2f0:5e4a:deeb with SMTP id d9443c01a7336-2f5049ff613mr19123875ad.47.1797339189039;
        Tue, 15 Dec 2026 04:53:09 -0800 (PST)
Received: from localhost.localdomain (ec2-52-221-251-137.ap-southeast-1.compute.amazonaws.com. [52.221.251.137])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cf9fafsm18310155ad.70.2026.12.15.04.52.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:53:08 -0800 (PST)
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
Subject: [PATCH v2] perf/x86/intel/pt: Fix output offset for regions after a smaller chunk
Date: Tue, 15 Dec 2026 20:52:52 +0800
Message-ID: <20261215125252.3730949-1-gality369@gmail.com>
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
buffers with a smaller chunk before a larger one had wrong starts, the
22 others had none, and 1607 of 1639 TRUNCATED flags came within 2s of one.

[CAUSE]
pt_buffer_reset_offsets() programs the hardware to write at

	head & (pt_buffer_region_size(buf) - 1)

within the ToPA region that contains the AUX head, which assumes that
every region's position in the AUX buffer is a multiple of its size.
The regions are the chunks rb_alloc_aux() got from the page allocator:
each chunk is first tried at max_order and rb_alloc_aux_page() falls
back to a smaller order only for that chunk, so a buffer can be
2MB + 4MB + 4MB + ..., with the 4MB regions at 2MB mod 4MB in the
buffer (their physical bases are still multiples of 4MB, as the
hardware requires). In such a region the hardware starts
d = (position % size) bytes away from head. pt_update_head(), which
computes the region's position correctly, then reports the gap as
data, or takes a write pointer behind the old head for a wrap and
advances aux_head by almost the whole buffer.
Since commit 5768402fd9c6 ("perf/ring_buffer: Use high order allocations
for AUX buffers optimistically") this can happen on any CPU; before, it
could on CPUs without multiple-entry ToPA (PERF_PMU_CAP_AUX_NO_SG).

[FIX]
Compute the offset from the address of the page that contains head:
a region's pages are contiguous, so data_pages[pg] minus the region's
address, plus offset_in_page(head), is head's offset within the region
wherever the region is in the buffer.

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
Signed-off-by: ZhengYuan Huang <gality369@gmail.com>
---

Notes:
    v1 -> v2:
    - Reworded subject and changelog per Adrian's review: the regions meet
      the hardware alignment requirement; the bug is the assumption that a
      region's position in the AUX buffer is a multiple of its size, which
      fails when a smaller chunk comes before a larger one.
    - Adopted Adrian's expression for output_off and dropped the
      pt_buffer_region_start() helper and the pt_update_head() change; this
      also removes the loop over the ToPA entries on every start.
    - Removed the Assisted-by tags.
    
    Testing: builds without warnings with W=1 (x86_64_defconfig and
    i386_defconfig, gcc 13.3), checkpatch --strict clean, applies to
    linux-next and tip perf/core. The reproducer and the kprobe scripts
    are available on request.

 arch/x86/events/intel/pt.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/x86/events/intel/pt.c b/arch/x86/events/intel/pt.c
index 3782af40f0..1efc83d2b0 100644
--- a/arch/x86/events/intel/pt.c
+++ b/arch/x86/events/intel/pt.c
@@ -1210,7 +1210,8 @@ static void pt_buffer_reset_offsets(struct pt_buffer *buf, unsigned long head)
 		cur_tp = topa_entry_to_page(te);
 		buf->cur = &cur_tp->topa;
 		buf->cur_idx = te - TOPA_ENTRY(buf->cur, 0);
-		buf->output_off = head & (pt_buffer_region_size(buf) - 1);
+		buf->output_off = buf->data_pages[pg] - pt_buffer_region(buf) +
+				  offset_in_page(head);
 	} else {
 		buf->output_off = head;
 	}
-- 
2.43.0

