Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226322;
	b=JiohTLlilYnYlERfHqfTmnjJm9vkQdmLHwRaGjV/eH/haiI1Niv6Drnz0fQr/FILlDh1
	 Shup8IRM71rZ1XDXDxUM+EGoe2amF3p+35RiZRZ4bqzpZg9fis67XpFw1/kS4GBarH3Pr
	 PlXunJ5CafxEWiCC2LT2cTFLI6lpkMDCOfycCOQCyHQjosKy3osahCmB8EUf9Fo9epcAT
	 HNvStonCPL4OpzsMmBZByrHVjahZRkYdRnU/wjYTarP/F9Ai4EfYaQTms2QKHSjNpNACH
	 7wbHSAJmzmDk/KrhpJbJCxk25SeWh+T/4AGTJYeA/AJAwpSFZAdEWKzy81vLMPxEdsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226322;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=2OTwgWKdI2rAQDeBtWbwELzE3a36A/rofvaa7n8r7Uk=;
	b=cYwd9rv//sFoX+kLRsVoxHHwDU0PJYy0ptFapCved76TC/yo8ZOMZsPrpJxpR1hLub53
	 67Ba25T/RdnP4tBI3Elny7HmJ2mocSmcZARu4/WuNQihdt+jti2b4tva6XPwVez0bALGw
	 O0YXorBiOi3HobwQE3hQhMoCppV00rDggdmAciNNmimHA+mmsmJQ8d3eOvqpakzZqjstR
	 bZs7tMLtniiCmiKCbCmOWRivTUv1sSG4XaUiF1wENwJ6m8VxuJuLQnRG9S3sIo1Hi+EbV
	 p5X0wBptRVT37l4m/uSCspid/YpnU6UyAS8oxd0P4JxSVjNgR3EUmd50fsZ1DDn8s2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=omipRH1I;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 07300606A325;
	Wed,  2 Dec 2026 15:45:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07300606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=omipRH1I
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 0F3FF1570;
	Wed,  2 Dec 2026 07:45:18 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 9CD843F7D8;
	Wed,  2 Dec 2026 07:45:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796226320; bh=HSAk5H23jr/DoA9YTnYInp71iZO62HadZyoK29KcKGw=;
	h=From:Date:Subject:To:Cc:From;
	b=omipRH1I8Q46tfpo6zzk47ZA9rT2CgXnS/zBzf2p7K4VOxL1COy0Chlnb6etrvszR
	 Jpy2lPEyPbxqqP7NnLEDp8UqYFvDZuQ//0f2+IHldbFmv84dmRGM1H4552iXwZFYld
	 XA+ZVTA8T+X+7YQEoT3zRNk3ttJLwX8HsB+yRnHE=
From: Leo Yan <leo.yan@arm.com>
Date: Wed, 02 Dec 2026 15:45:11 +0000
Subject: [PATCH] perf/aux: Order padding stores before publishing aux_head
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-perf-aux-padding-order-v1-1-7c69fb8b43f7@arm.com>
X-B4-Tracking: v=1; b=H4sIAAY9EGsC/x2MOwqAMBAFryJbu+AHU3gVsVjNi24TwwZFEO9us
 BmYYuahDFNkGquHDJdmPWKRtq5o3SVuYPXFqWs61xZwggWW8+Yk3mvc+DAP4wE9xAVpFjdQiZM
 h6P2Pp/l9P103j3NoAAAA
X-Change-ID: 20261202-perf-aux-padding-order-5e3ea6fa0b65
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Will Deacon <will@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
 Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Ingo Molnar <mingo@kernel.org>, Leo Yan <leo.yan@arm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796226318; l=1432;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=HSAk5H23jr/DoA9YTnYInp71iZO62HadZyoK29KcKGw=;
 b=3QvF+2Fe9tXG5fXgynvmtxmVpagqb8vxsIcBPeYyhzHDvsCXH+WF+Nd/5apUM9+frk5NgpXlP
 xWmi6JWztgnDa1bZ0450q6kNjgu3vgTRUsQItMv81s254KlhhM5qK1t
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=

Drivers commonly fill alignment gaps with CPU stores before calling
perf_aux_output_skip(). Put smp_wmb() in the helper so all callers
order their padding stores before publishing aux_head. This pairs with
the reader's smp_rmb() after loading aux_head.

Fixes: 1a5941312414 ("perf: Add wakeup watermark control to the AUX area")
Signed-off-by: Leo Yan <leo.yan@arm.com>
---
Intel BTS, Arm SPE and CoreSight TRBE all use perf_aux_output_skip()
after writing padding. Ordering those stores in the helper covers all
three callers. Each PMU driver still handles its trace hardware's
synchronization requirements.
---
 kernel/events/ring_buffer.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/events/ring_buffer.c b/kernel/events/ring_buffer.c
index 95f4fbdfd2764de5b72d901d778c46302f525fad..b564abb7f1e8f798997683b753ced73fadafdcd3 100644
--- a/kernel/events/ring_buffer.c
+++ b/kernel/events/ring_buffer.c
@@ -558,6 +558,8 @@ int perf_aux_output_skip(struct perf_output_handle *handle, unsigned long size)
 
 	rb->aux_head += size;
 
+	/* Order any padding stores before publishing aux_head */
+	smp_wmb();
 	WRITE_ONCE(rb->user_page->aux_head, rb->aux_head);
 	if (rb_need_aux_wakeup(rb)) {
 		perf_output_wakeup(handle);

---
base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790
change-id: 20261202-perf-aux-padding-order-5e3ea6fa0b65

Best regards,
-- 
Leo Yan <leo.yan@arm.com>

