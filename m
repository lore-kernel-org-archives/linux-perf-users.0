Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913075;
	b=X0U5j3TvwA5TEOppzDR8baMau3YMOMbPpfDSAJFVpPnb+D9/BCUJPH/I7C+V7+IiEUpu
	 V/MDNyNkqyq5GznRAcZ2tNU5XIAT+UGXAPIQIpuVlYDAOBTsyADVo68yBlH06y4BbsV0g
	 +eUkRWSD2dLM2rYPBwiRz64JTO7KIdI7GRQInJjxzkpXSi0ekPwvHVglSGSOKLM98Fpf0
	 2hQ80rb22Gs9Qs2tt2vHjns68M+ITbEAz5gThglMvjKKXoKwSuwwRV8xywcN6jMQ5ug1o
	 lOYFO9hEg49pUNimPXbN0DMRuAgKWnXHIYBnZq7SX1mt0VUSt9EEBi36YOxGjTkO8LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913075;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iVZVV5i7/rzPLfeRrUEOJEGifhm5XtF8Rrx6Otht7NM=;
	b=LdK8RmQcgytdSBg+PAZvEire8Rb9Gb/QXe8oISYqI3bKK6yoFaufTFn26f0jVvxiobTw
	 0MGh6Zu81ARVLlKnqXsLdETsusDUkbl9tya7FWIbivZ2FOorFLOdd0wcIHDDjf0cUxyKA
	 t2EuUVmqh9cmRjnEFyOIWW/hD6sFZPwisd8pyfVvUBICVhWYinKoghfCT7zFbiqn+53cU
	 0Xe1nPo0zVy2/8is04z8jpALFYPE5bWVzP3Rcgnl9xc4W4qC5aLgfr4lkdNIUZgg7r0Gx
	 pT6mlQ9f1ty+1hXlqynQcT1MhkE+9hl/gQD1V/JysBbGcP7Rkm8Snip/cetRuNbg+Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="zTiwez/I";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=OTjBXMrn;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3400606A680;
	Thu, 10 Dec 2026 14:31:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3400606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=zTiwez/I;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=OTjBXMrn
From: Nam Cao <namcao@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796913073;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=iVZVV5i7/rzPLfeRrUEOJEGifhm5XtF8Rrx6Otht7NM=;
	b=zTiwez/ILiLPKFg7XyoMp8IwQUH9Nf+XN8N8DYITJtEGlu5p5qqA4oV1Eq5O6moel7wx/H
	i4yUuEOK1uoYh1rW2erK/Yn88wdem+oAZdmddAkYIee/Fd3y+ckKPhC3PkSM6QU8zkVFdP
	sKEh9n1yTgMpi5SCOLA9JN/B2aPff9kVLY3alXdxmnqlTU/j+iAIijlRLYkySuEI7k0sp6
	mJKhFX5Kixbq9+IL59JGgBORzAAo+gLzwlY71rE/MAaHKFFVcsZ07CWvQeucGbEvBkDaGF
	uq18bxQxcRGWBEHEjYRo+UlDqQTbIykdBBDdm5Lr5ofnzPRzrIcazUYv8c5VcQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796913073;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=iVZVV5i7/rzPLfeRrUEOJEGifhm5XtF8Rrx6Otht7NM=;
	b=OTjBXMrnSb4F8RVfhMuge5kVKGBYz+k0pCRtz8hIeMqxfKr6xjyR8EdaRy23b5T2FlpNSo
	AEclq5tsU9ypjYAQ==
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
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v2 2/4] ARM: Pass unmasked fault address to handle_mm_fault()
Date: Thu, 10 Dec 2026 15:31:00 +0100
Message-ID: <4ce48b881d7730ba98140085dbd6cbae4b8ed5df.1796911662.git.namcao@linutronix.de>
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

It is not necessary to pass the masked address to handle_mm_fault(). None
of the other architectures do that.

More importantly, this causes imprecise addresses to be passed to
mm_account_fault(), causing PERF_COUNT_SW_PAGE_FAULTS_[MAJ|MIN] to report
the wrong addresses.

Pass the unmasked address to handle_mm_fault().

Signed-off-by: Nam Cao <namcao@linutronix.de>
---
Cc: Russell King <linux@armlinux.org.uk>
Cc: linux-arm-kernel@lists.infradead.org
---
v2: new patch
---
 arch/arm/mm/fault.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/mm/fault.c b/arch/arm/mm/fault.c
index 19575a1afa31..e5ded01033d5 100644
--- a/arch/arm/mm/fault.c
+++ b/arch/arm/mm/fault.c
@@ -446,7 +446,7 @@ do_page_fault(unsigned long addr, unsigned int fsr, str=
uct pt_regs *regs)
 		goto bad_area;
 	}
=20
-	fault =3D handle_mm_fault(vma, addr & PAGE_MASK, flags, regs);
+	fault =3D handle_mm_fault(vma, addr, flags, regs);
=20
 	/* If we need to retry but a fatal signal is pending, handle the
 	 * signal first. We do not need to release the mmap_lock because
--=20
2.47.3

