Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961421;
	b=4BcqRxLqgg2jpJRrZ6mUMnAJSzYIfB/QyDMWQV2YNyGVTUt8oJxUTYdkfEG+SbjiugIy
	 pJZLENwStFhYdtCTDJ4e30lRa7Il+psS9kBoRHnGC0fsqIv7uOeg0e3j65KTCynhWbJgO
	 I0LbQdXbZ4PH/qCWDYz2VOJnT9mNOucv4ovHpPCgfbNjuwUagNMQR3UrFLZwy1HIMEXrk
	 +gEJngX85+6TGh56nEytMkJv+BgNPf1vthzY9Kmmdc8P+Ei0LfzG0e7z7B7ZHJ9NpVxmX
	 LhxEd6M9BCwCj2oVObcEV46Z02ChLTc43ilEPyR07jf0C7VhtX7KI9GqspdWPDeMG0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=e4n9Y6CfJczzoyI5bOT75PgR4kmb2E3+lHP5au2a0eQ=;
	b=ErVrkREkxa0rJ7sjjZFwzTtKUoYm23sJySC8sVsz8KNBaGml+bz0iMNsfwF1h/noqC1N
	 kvgFBXtWQ9L5Ac0LFaSYdVR2aN4PJqFtgdlGBrPHMtn/BfEh+S4IflH+GgSoyUuImG8MI
	 x1ItaocQ7a/E+OGI6LTAwfMXBjf7O4BWCCuLQRg8hcpKK2Ai973BC5sXylb4u7z38Ql1T
	 4+rnVM2fzjjpDsa3Zchg4ZrjCYn4GZ8fsu/Mwt6POHfhZDarUhMB0aq/k2FnOG5/i73Vw
	 Ip+4PyYNGO/u5n4UpAifBWSkWwuJ0A85uCDNnySOSwHFgEBGn16hq6Y8Bla0XvUpUbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tsehanlin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eYlJ4i1X;
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB667606A335
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 03:57:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB667606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tsehanlin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eYlJ4i1X
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce139d76d1eso410162a12.0
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 19:57:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796961420; x=1797566220; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e4n9Y6CfJczzoyI5bOT75PgR4kmb2E3+lHP5au2a0eQ=;
        b=eYlJ4i1X5oRsE07bdA7fhkbI0FjRax8dJseGCScIbouPywMu3T6iQiGkEFA3gCvCch
         cpze5eQ+y77qJ91asz8U6xl2IQJs/ak01k8x0fsrRRce2SGIkiWLC90wMIAliYOWN5Je
         XayWi+M3Hnt1EzW9pZwuDAZgDIqyKopF1n60QvT+0jZbfJP8tbLef8mRGMIocw237xqk
         lXR6VQeyA8hLj3WWulj03/3L+Q2f1BpjB0fnoUvTMc3KRbfeBHarWyynZSeG1emZYSyp
         97qGqo1Hj+MPiQLPc0mATwvrbnJsnApcw96mCGT074OHYAsAL/d/RxH9NPwf8tCtSsVV
         BVOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796961420; x=1797566220;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e4n9Y6CfJczzoyI5bOT75PgR4kmb2E3+lHP5au2a0eQ=;
        b=qnmtZjrEyrQT/3Dq12OcweIn17V9JY4WrqAARMI/p9F6Q3jtiNeLydjzqRLbej8Lg8
         htNGnBSb8i/zSdbnpHXJh6riXp0xI7eVD0zUmvNHKmkA5KZGWwkU9QCqyv4noVqLhtCr
         5ZRZB9QZbCsM3m7XVA5UthpWra6hBF55QFIn/3sLVS8ZjtX/FDYzfuPgBdPMoRlvUHZ1
         3iFoOIo9fuJdDvYa/Vj0Meru+KcoIwLwatQKX1mcB1QAbmfX0kBeZJXOt8AYBBg7ew3I
         hDHgaFoWdpgjTtpxikxqNB7CSMBPKvCgiE0PIEgGP7e4qhZUHkngNLMhGpCD+TGSDIkB
         TwPw==
X-Forwarded-Encrypted: i=1; AL+hErGJK21VJIIO0aMTg8zZEd+Lox61/7/en3zu+e0rXjUILbHKYQJmaB8A51Kz/M7bPvY07am8SPWRQpw0gy1mTWrV@vger.kernel.org
X-Gm-Message-State: APuU4Z9pmw6fUGCt+pVSeuXJ6CqIy0zX17VUyH67F1Mdi2WNfmCaRWg+
	ogDUQMnSx6p6WRSi9Ao1q9HdcYFm+8J/MjeBB2LJ/UVDeND/EIuBQjGBIqcSrhcRLJ6EJXxWRr3
	QOz8qTVSVFFPE9g81wA==
X-Received: from pgcjt6-n1.prod.google.com ([2002:a05:6a02:8b06:10b0:ce1:688a:ba26])
 (user=tsehanlin job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:8203:b0:3eb:9e92:e1df with SMTP id adf61e73a8af0-41f3248c9famr1581567637.54.1796961419955;
 Thu, 10 Dec 2026 19:56:59 -0800 (PST)
Date: Fri, 11 Dec 2026 03:56:31 +0000
In-Reply-To: <20261211035632.2181390-1-tsehanlin@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211035632.2181390-1-tsehanlin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211035632.2181390-3-tsehanlin@google.com>
Subject: [PATCH 2/3] perf/core: Fix unsigned underflow and race in wakeup check
From: Hans Lin <tsehanlin@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Hans Lin <tsehanlin@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In __perf_output_begin(), the local variable 'head' is declared as
unsigned long while rb->wakeup is local_t (long) and rb->watermark is
long. As a result, 'head - local_read(&rb->wakeup)' promotes to unsigned
long and the comparison against rb->watermark is unsigned.

Because __perf_output_begin() only disables preemption, a nested IRQ or
NMI perf event (such as an x86 PMU NMI or an ARM64 PMU pseudo-NMI) can
preempt an outer event between reserving rb->head and updating
rb->wakeup (with initial rb->wakeup = 0 and W > 64):

  Outer event                     Nested IRQ/NMI event
  -----------                     --------------------
  head = W - 16
  local_try_cmpxchg(&rb->head,
                    &offset, head)
                                  head = W + 64
                                  local_try_cmpxchg(&rb->head,
                                                    &offset, head)
                                  head - wakeup (W + 64) > W
                                  rb->wakeup += W  (now W)
  head - local_read(&rb->wakeup)
    => (unsigned long)(W - 16 - W)
    => ULONG_MAX - 15 > W (true!)
  rb->wakeup += W  (now 2 * W > rb->head)

Once rb->wakeup advances past rb->head, every subsequent sample on that
CPU underflows 'head - local_read(&rb->wakeup)', adds another
rb->watermark to rb->wakeup, and causes perf_output_put_handle() to
observe 'handle->wakeup != local_read(&rb->wakeup)' and trigger
perf_output_wakeup() on every sample until recording stops.

Even with a signed comparison, an IRQ or NMI can also preempt between
local_read(&rb->wakeup) and local_add(rb->watermark, &rb->wakeup) when
both events cross the watermark, causing both to add rb->watermark and
skip a wakeup cycle.

Read rb->wakeup into a local variable, cast (head - wakeup) to long
before comparing against rb->watermark, and update rb->wakeup with
local_cmpxchg() using unsigned addition to avoid signed overflow when
rb->wakeup wraps LONG_MAX. If a nested IRQ/NMI already updated
rb->wakeup, the outer local_cmpxchg() fails cleanly without advancing
rb->wakeup twice, and perf_output_put_handle() still observes
handle->wakeup != local_read(&rb->wakeup) to wake userspace.

Verified on ARM64 hardware with pseudo-NMI enabled under high-frequency
perf sampling combining software context-switches with PMU events (4 MB
ring buffer, 2 MB watermark): wakeup-storm latching dropped from 13/20
runs (65%) before the fix to 0/20 runs (0%) after the fix.

Root-cause analysis and this changelog were prepared with assistance
from an AI coding assistant (Google Gemini).

Fixes: adb8e118f288 ("perf: Fix wakeup storm for RO mmap()s")
Cc: stable@vger.kernel.org
Signed-off-by: Hans Lin <tsehanlin@google.com>
---
 kernel/events/ring_buffer.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/kernel/events/ring_buffer.c b/kernel/events/ring_buffer.c
index 39448cdf758c..c89b98fb9909 100644
--- a/kernel/events/ring_buffer.c
+++ b/kernel/events/ring_buffer.c
@@ -157,6 +157,7 @@ __perf_output_begin(struct perf_output_handle *handle,
 {
 	struct perf_buffer *rb;
 	unsigned long tail, offset, head;
+	long wakeup;
 	int have_lost, page_shift;
 	struct {
 		struct perf_event_header header;
@@ -235,8 +236,10 @@ __perf_output_begin(struct perf_output_handle *handle,
 	 * none of the data stores below can be lifted up by the compiler.
 	 */
 
-	if (unlikely(head - local_read(&rb->wakeup) > rb->watermark))
-		local_add(rb->watermark, &rb->wakeup);
+	wakeup = local_read(&rb->wakeup);
+	if (unlikely((long)(head - wakeup) > rb->watermark))
+		local_cmpxchg(&rb->wakeup, wakeup,
+			      (unsigned long)wakeup + rb->watermark);
 
 	page_shift = PAGE_SHIFT + page_order(rb);
 
-- 
2.56.1.987.g2ec0ab4260-goog

