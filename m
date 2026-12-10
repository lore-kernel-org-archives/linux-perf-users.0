Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913073;
	b=MJsmF9wqn4FwcGC4ogMQ7qMw3Hyac+/VEYFVKwOFm29+KKFyfS0Y6T/p3wbO/wFHVEnS
	 CWcxSwt9cqxr3A/3OwnoqlDDN9fSz7I64Nra7biDI+onXWb2WXP6narF6nAQERy5HzS1K
	 7Q0n+tMu8NLlo1PcVhsuLJQWT6Y1+lasfoF/gAaFeNe6STdc3JaEX/ke68IShoyrejfC3
	 61uz47z+Oo429X+95Fj8/cEIWXBgMuHAlV1sBhEDluOQ4C5OkQaOC7shN3njIf99MirA4
	 CchFvl+6lnhGZk23UpjHsWTXdtW7JkKtaO5O1H3J7slGdRcrUIMNZbnr0Ok7EUb0Vfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913073;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qsUZbX0OZtrwD89BbJalFVzQ5svigkvOzrwqdgbV8tw=;
	b=BaTUGD+8TTR7DCLeg4HKBAGTdOKFYbSEmDSDe6NafomToJp/x+N0AHg679v9snNGDa5D
	 xUJw0fON9UytuOe1M1XZfplooe9jkyBwT3zUSN8TrpCrAGcb2r6Ernr4xQk0fkfT8rYON
	 V8rwoYOKKhfqQ8lXOEgGNScJ9sS/1KsqTxVQj8bZiKSpU7E2hHt4pAr+N1ho7Zu2gMoEg
	 8pEIIGVux9c5/CP8gHS98BIiIJpW1DUOLEXCUwqan/gaC2FBRL+PWh1CMK+ToocOprrio
	 q6/38AF4xH8VTdXqXDKGfK8AVRKbLdfhxLp0VLGH5yR6H9EWBnzgnHIu49SiPGOsmlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Bd2cJ6QS;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=7vpwmfJH;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CE7B606A32F;
	Thu, 10 Dec 2026 14:31:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CE7B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Bd2cJ6QS;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=7vpwmfJH
From: Nam Cao <namcao@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796913071;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qsUZbX0OZtrwD89BbJalFVzQ5svigkvOzrwqdgbV8tw=;
	b=Bd2cJ6QSpHnqirzg/sMCprMT7smUspn9NkdyTFq1n7ofRk6y/Ay9QN0dNbJE4exNiL9ggY
	y5wSlOgxxjfWF/SupY2p36kElVraLcJExIXraWsDipQaeXu+dms+rz1twZPLZwUs3dcoEt
	ci+MIxd356IW0h2dlTMjiDbDRsz0xjxCS0JhXYq6Ak29fhC+Ry2ehIvWei4NRlePrVFm+7
	OLsKDSMcoxa5DrTbwbnK831S50gChq/GuagMYZ38yRv0tYF+kRtwW92jHx48q0LPtAdh4O
	XGBHvAtrt6fdMvDrSCctbdcgsbLCdhjIuX8kfcyhrdYy7j4VEtm+jx+QbTTN5Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796913071;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qsUZbX0OZtrwD89BbJalFVzQ5svigkvOzrwqdgbV8tw=;
	b=7vpwmfJHSYJ5p0r6CvTHAYCGmIBBTQKSpAMHjcyoRXruGVc8ijxTA7QNWzwW+Qkj1Af30H
	hLDsO3paLd2z8HAw==
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	David Hildenbrand <david@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Justinien Bouron <jbouron@amazon.com>,
	Nam Cao <namcao@linutronix.de>,
	kernel test robot <lkp@intel.com>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v2 1/4] ARM: Add missing linux/string_choices.h include
Date: Thu, 10 Dec 2026 15:30:59 +0100
Message-ID: <4094a42557c36b607aa78d4f4de613619c14db03.1796911662.git.namcao@linutronix.de>
In-Reply-To: <cover.1796911662.git.namcao@linutronix.de>
References: <cover.1796911662.git.namcao@linutronix.de>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

str_write_read() is used, but the header where that function's declaration
resides is not included.

The code still compiles because the header is implicitly included by
linux/perf_event.h.

Explicitly include linux/string_choices.h, so that linux/perf_event.h
inclusion can be removed by a follow-up commit.

Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261207232920.VE8AQ6qm-lkp@i=
ntel.com/
Signed-off-by: Nam Cao <namcao@linutronix.de>
---
Cc: Russell King <linux@armlinux.org.uk>
Cc: linux-arm-kernel@lists.infradead.org
---
v2: new patch
---
 arch/arm/mm/fault.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/mm/fault.c b/arch/arm/mm/fault.c
index 0a09d4ff7718..19575a1afa31 100644
--- a/arch/arm/mm/fault.c
+++ b/arch/arm/mm/fault.c
@@ -15,6 +15,7 @@
 #include <linux/page-flags.h>
 #include <linux/sched/signal.h>
 #include <linux/sched/debug.h>
+#include <linux/string_choices.h>
 #include <linux/highmem.h>
 #include <linux/perf_event.h>
 #include <linux/kfence.h>
--=20
2.47.3

