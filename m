Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797317248;
	b=ZOyfIl22+3x1pHRIm4VmH31rzs9EggHBCzMKbmkNfRaOmT2NKI7vW5AeEETTGU7mvJX7
	 iOqAllFRNuz7kM4/9aPvuqQ6EJC5/JI4CxREodgf9c+KYlNdGK1RypC+h0TP+TFdZCB+B
	 mVshmfZ1+2c7oUH6KEICQ4ATseC4n7igi/Vxs8z/pq0ElbIrckbZNJwiXkclN0oCRFbVC
	 7/sY/hZIs3CbAbC6wLKZBPHMlz0RRnU18w37GoeGJNUO78Da/qWTJzVKapQbDYsJNsg9E
	 8dYd6GF/MgkE73Z+4MUHmvcc2nZCbRa0SG1NhM7Bn22ZQfzG1pVokO7qbMx1bV8QBKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797317248;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-MBO-RS-META:X-MBO-RS-ID;
	bh=hd8BZ9tcRG7XdwjLkteMiSvf02H8j7CK3DLw+6A5Sow=;
	b=iCTWcnPuUizr6l5hWpH8bLPv14DgQs9+kZuoehw2TV56hgoZDl+pxJXt/12aIt3LxvC6
	 dKx12SYj54vwgz7ya36YveIwEie6hROdhyjQHsxxgEUbqYTi/IWB8Z7iLNNhQaRD5xUsO
	 AIMWpGQGKySB0c5mp9plXCIzST2f6JSq8wmrgsg3vjG/+x5yy/VI6sNoa3J9pziaQpG7M
	 i2hXnX3gPZvJrwC3liqq63kR1GseB1CVtLKbzMsNBtQJpN741ICnu5yC9Dk/q9tV9G8xg
	 KweUZ8Dh4VkXK8iwS0bNcqqYIzhJoqFn+1/5U99QxfBLRzfN3N4oNXrX/iTWQVjwLBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=pcT4svJK;
	arc=none smtp.remote-ip=80.241.56.152
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84CAC606A31F;
	Tue, 15 Dec 2026 06:47:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84CAC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=pcT4svJK
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jpSK73GCBzKqLj;
	Tue, 15 Dec 2026 07:47:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797317243;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hd8BZ9tcRG7XdwjLkteMiSvf02H8j7CK3DLw+6A5Sow=;
	b=pcT4svJKDTALudyWysBuzqKLucuNnFFl1qEURL5pJy+VYNUd9Eh7U3GO2YmvvIEVmsMYL1
	A13Iu3CAA10D9FwnabNlqi09kkBfHpQbB9w9W1KBv+bcvTzbbsia8TGEJrGt0dKjaPxqxx
	2D7KT4ugfnBo8NzorkObUxuGKg8wsfxxht8AeOzzQlXyUfZ8WYkBVC7DwXqxfPfXEUSNT6
	cL/lUkE7SCA2F0Lv39ghxUIQV7xuJgQxnKPMnLksAU0jsWluPag0fasjzVbjlAM180hqBZ
	hIaxKdUdrUjRMKSya9RjYkT8rNX8wJZb1uaT6WmAzAgrgtpqScNjk7sD0yuVIQ==
From: Oancea Catalin <john3@mailbox.org>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
Cc: Kan Liang <kan.liang@linux.intel.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ravi Bangoria <ravi.bangoria@amd.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>
Subject: [PATCH v7 3/4] perf/core: Do not start a throttled event from perf_adjust_period()
Date: Tue, 15 Dec 2026 08:47:11 +0200
Message-ID: <20261215064712.2176-4-john3@mailbox.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215064712.2176-1-john3@mailbox.org>
References: <20261215064712.2176-1-john3@mailbox.org>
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
X-MBO-RS-META: quu5xuddtribo8bg1qofdk69qujjamqx
X-MBO-RS-ID: e24ef16021ae4253d76

__perf_event_account_interrupt() can throttle an event, which stops
it, and then adjusts the period of an event in frequency mode. When
the period left is more than eight times the new period,
perf_adjust_period() stops the event and starts it again. The event
then runs and takes samples while it is throttled, and the unthrottle
of its group starts it a second time.

Tell perf_adjust_period() that the event is stopped already, as the
tick does for an event which it has stopped itself. The period is
still adjusted.

This was found in review. The x86 drivers do not get there: they set
the period up before they report the overflow, so the period left is
not above the period, and one adjustment lowers the period by an
eighth at most. Judging by the code, s390 cf_diag events do get
there, because they keep the period left at the value given at open.
That was not tested.

With the condition forced by a test-only change, in a KVM guest on a
Ryzen 9 7945HX at one sample per tick: without the fix a cycles event
took 240 samples while it was throttled, and as the sibling of
another event it made x86_pmu_start() warn at the next unthrottle.
With the fix it took no such sample and there was no warning.

An AI coding assistant (Claude Code) was used in the analysis and in
writing the patch.

Fixes: 9734e25fbf5a ("perf: Fix the throttle logic for a group")
Reported-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
Closes: https://lore.kernel.org/all/ce0ace09-9e77-4082-9909-1d59e987401b@linux.intel.com/
Signed-off-by: Oancea Catalin <john3@mailbox.org>
Cc: stable@vger.kernel.org
---
No change since v6. Dapeng found this in his review of v5 2/8.

I could not reach it on x86. All x86 handlers, PEBS and IBS included,
set the period up before perf_event_overflow(), software events keep
the period left at or below zero, and hrtimer events are not in
frequency mode.

Of the other architectures, s390 cf_diag gets there by the code:
cfdiag_event_init2() sets the period left once, from
attr.sample_period, frequency mode is not rejected, and each
adjustment lowers the period by an eighth. I have no s390 machine and
did not test that.

The test of the changelog, on 09a36f3815fa with patches 1 and 2 and
with patches 1 to 3: for every third event which was just throttled,
the period left is set far above eight periods before the adjustment.
A cycles event in frequency mode is opened again every 100 ms, for 8
seconds.

 - Without a group: 160 forced cases and 240 samples between a
   THROTTLE record and its UNTHROTTLE without the fix; 318 forced
   cases and no such sample with it.
 - As the sibling of a counting leader, counting the kernel too, so
   that it overflows again before the irq_work and is stopped at
   once: 146 forced cases and the warning in x86_pmu_start() without
   the fix; 79 forced cases and no warning with it.

Stable trees which do not have 67b34211a9eb ("perf/core: Use the
elapsed period for frequency-mode period adjustment") have
hwc->last_period as the third argument of that call. Nothing else
differs.

The fix covers the event which was throttled in this call. A sibling
which a group throttle stopped earlier would get here with a return
value of 0, if its driver still reported an overflow for it. The x86
handlers skip a counter which is not active.

 kernel/events/core.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index ffb52184a65c..bc8e55d23fbe 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -10959,8 +10959,12 @@ __perf_event_account_interrupt(struct perf_event *event, int throttle,
 
 		hwc->freq_time_stamp = now;
 
+		/*
+		 * An event which was throttled above is stopped. Tell that to
+		 * perf_adjust_period(), which would stop it and start it again.
+		 */
 		if (delta > 0 && delta < 2*TICK_NSEC)
-			perf_adjust_period(event, delta, period, true);
+			perf_adjust_period(event, delta, period, !ret);
 	}
 
 	return ret;
-- 
2.56.1

