Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796771846;
	b=ExiUNz3jyhO6YcgNjAYNVJcP5c2aZYTt0Im4JCjKWhg/d98qNZVhcpArtOehJ9RXtxBM
	 HGEJxO3rWoC5oQnhS8c4FNqGfGAhvFPNBy+W2z7OJ62cNURbGxudsAkep2d0diW1rzDjt
	 Iu7BLUO0goiFYFHsrYJf28AirhZ3uUAXy076mBLHtBROguzDv9ogfDITqAh1nJIebOhX+
	 EFzdqSe978LLAk7YQATYbdXkdkiQM7o6qgz7pe8cx0DdyRPuFTRMsZyvIVUBYslueF4t+
	 oz9dkTn9iyiM6/OycJ/8KOpkKzaGxigbVN8uVG9+Dn6LEgRlH5x1JXEi6la3zxXZoSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771846;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-MBO-RS-META:X-MBO-RS-ID;
	bh=1IXxKC7SKu3/OSe4CrjVGdCr9krwENPZZGMv53ibzkk=;
	b=cA2B12T/3CjG7dHvhZl9yf0AkzTKO+If0b4nCEK40gure2Mgf0isHhtBeDiZ0a9H3BQF
	 5TPl8YqRY+Qpcnmc2lKxJyjfcOx7eG9k2bJnWRM6BTGQnSgY5wzdysPwLFIMHH7MKz3HB
	 XAJqtsc04aImXTOznSj0BbqYakGV98SMNmg2dhwPDEfYU6WPYYQQwgevqnlMQbCcLDGqO
	 k1u/L1Qzb1WIQxP69b1ceVYIyD8lJobgxQVnX++hgS+CJvm0/VVxpcxx2Hep+Exd4ckzx
	 wrYv5NW97h71S8yDJPMhYMHgiX5mB9/J3T0Ho8GVHTbQzn/h7RxZK8vYg6O6XaQrMwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b="fG+/9GOK";
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 911A8606A6A7;
	Tue,  8 Dec 2026 23:17:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 911A8606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=fG+/9GOK
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jkZcX4HHVz8vT3;
	Wed, 09 Dec 2026 00:17:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796771836;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1IXxKC7SKu3/OSe4CrjVGdCr9krwENPZZGMv53ibzkk=;
	b=fG+/9GOKGd9FPzwCmCFfEb694SMlgzwfB+XuNM/xxZcHyjsyK0EId85MCnm7iANtJMKQQO
	qkhmhNtzbOypQuKknv50bLmAqds8mCeN9jrSM34Cr1UdaJopPKEXUg9nYAdZvCNpX4VaJd
	uCz4DVCWZXNn07CiBgXU95T/03EWCw7KvLsxEwEC9D1BzDImzaFRcGeAvJCQ37RMItftDR
	JHAzMrl1YiBYrcV7nKttTDCUifV+qwaYGDQL8e85SK77zNAKdspOjkk9Zq4GnHImVIIXV4
	9k7jISx7gLV49Fja5Ap6zcbSw0G9OZ4LSzFbjaKx8RoF7vaPIXFDTEJmcrAb/w==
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
	Thomas Gleixner <tglx@kernel.org>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ravi Bangoria <ravi.bangoria@amd.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>
Subject: [PATCH v6 3/5] perf/core: Do not start a throttled event from perf_adjust_period()
Date: Wed,  9 Dec 2026 01:17:05 +0200
Message-ID: <20261208231707.58243-4-john3@mailbox.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208231707.58243-1-john3@mailbox.org>
References: <20261208231707.58243-1-john3@mailbox.org>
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
X-MBO-RS-META: d5uez5hup15sqs9xmf4kxfahuje84cqs
X-MBO-RS-ID: 09eb843260920fe9378

__perf_event_account_interrupt() throttles an event, which stops it,
and then adjusts the period of an event in frequency mode. When the
period left is more than eight times the new period,
perf_adjust_period() stops the event and starts it again. The event
then counts with its throttle mark set, and the next unthrottle
starts it a second time.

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
Ryzen 9 7945HX: without the fix the event is started and the next
unthrottle warns in x86_pmu_start(); with it, 150 forced cases and no
warning.

An AI coding assistant (Claude Code) was used in the analysis and in
writing the patch.

Fixes: 9734e25fbf5a ("perf: Fix the throttle logic for a group")
Reported-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
Closes: https://lore.kernel.org/all/ce0ace09-9e77-4082-9909-1d59e987401b@linux.intel.com/
Signed-off-by: Oancea Catalin <john3@mailbox.org>
Cc: stable@vger.kernel.org
---
New in v6. Dapeng found this in his review of v5 2/8.

I could not reach it on x86. All x86 handlers, PEBS and IBS included,
set the period up before perf_event_overflow(), software events keep
the period left at or below zero, and hrtimer events are not in
frequency mode.

Of the other architectures, s390 cf_diag gets there by the code:
cfdiag_event_init2() sets the period left once, from
attr.sample_period, frequency mode is not rejected, and each
adjustment lowers the period by an eighth. I have no s390 machine and
did not test that.

The test of the changelog: for every third event which was just
throttled, the period left is set far above eight periods before the
adjustment. Without this patch x86_pmu_start() warns at the next
unthrottle. With the generic handler (clearcpuid=perfmon_v2) it was
159 forced cases and no warning. The runs were on the whole series
with the restart of patch 5 switched off, so that the event is
throttled in the overflow path.

Stable trees which do not have 67b34211a9eb ("perf/core: Use the
elapsed period for frequency-mode period adjustment") have
hwc->last_period as the third argument of that call. Nothing else
differs there.

The fix covers the event which was throttled in this call. A sibling
which a group throttle stopped earlier would get here with a return
value of 0, if its driver still reported an overflow for it. The x86
handlers skip a counter which is not active: in the forced runs of
patch 2 no overflow of a throttled event was accounted.

 kernel/events/core.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 687bdc015489..b09bde73d36f 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -10914,8 +10914,12 @@ __perf_event_account_interrupt(struct perf_event *event, int throttle,
 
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

