Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913072;
	b=3bUx22SwVoTN6goLD9QtmmsRRjhfpE98gb0ckTDY/HLjLLecYV5W+LXzNmlpWFOMeoji
	 E1aFtZtvSAVceH/EXkvh71k6pfdN5fm3HZI+9aFCqCtSPWW8+2E2zaTFoHLAG3Wr7q6ER
	 8wesyHFrloaGDzALf02HZVxNGP4jUe67QX1GXfcvTevBP7PJ9peCFdIJsNBWnLBUtiNGh
	 qaOIvTAiCnVDa8aqorfNn0Xic9dv/TbYkb5dqvCJaJNewacn+Juox4+LRKn9ny71uIou8
	 CMPHnQ0fXWv2ZL7cpxWcSIPhcHbI1+m/kNsbcEzAE7UrZS8SqqrbNoybhQFiIQ+FdNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913072;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=CR6jDR0RMBejGF+Q7CucTRtdbfT/FmYFhKam6TTwqHU=;
	b=LziYcerMM7EoH0f5m9W8VeqAx/wyp4gyy/dSsexWzybfX5Q0eaitc0sCXoqjF//PbPu5
	 HuF0BP2h5gjAQIs8vDlCbKgdSbXG8NzQVOh7udv6GYZH1o0svCOsVgjAnI+mDrkmSdHZS
	 2Eu7SW1K48wLaO48cCxDa8UYl7f+vobeZQQ98LWEy0tJJJfn+8QoovxBHp3HMVTVzA/o7
	 0QnFkfaQTCCKq/mFBe0WgZTaNNon6F9rI7suxvY3F/3eToET2LTIz0DpTNEYAaOLdvSXP
	 2xG1f8YdLgpWZ2SrUnJWTe/XpAHcKU9X6ovnINCKDxh8gFx0PXSnFcJB9Gq+Zq+U07A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=MA7FqUBE;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=CFCEZRu8;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6FAE606A329;
	Thu, 10 Dec 2026 14:31:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6FAE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=MA7FqUBE;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=CFCEZRu8
From: Nam Cao <namcao@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796913069;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=CR6jDR0RMBejGF+Q7CucTRtdbfT/FmYFhKam6TTwqHU=;
	b=MA7FqUBEjNlzWsol4YQpc1EUuj1rtfY8n1vvh5rAAQtUAxbdUSDaiIB/QXnS89ralOhZCi
	POfjf/TnNWIwM7AqU/E56pvVEXvY4zMJ9l8ljCumuL+jVwZFkKuaNRYKbxAgjPl8lF8DwQ
	kOrENsbpWTMxeG85gjeYvCZlJhBgSG69GbbnR6vC1xa3kn0GB7285r8h9nbzHEFHv1IqXl
	2r5du8SS5vEhXQdkV62JCUwfZTFGlQCGp+LLNNsVPnLi9hKRRMmWLjo3A0c/jsgKddaNjv
	7ldiR1aI1dmHXGHAQy4yQh6DsrumgNYQM6T/TD9GGG0MTw+AqfdJUhjYHfJtVQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796913069;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=CR6jDR0RMBejGF+Q7CucTRtdbfT/FmYFhKam6TTwqHU=;
	b=CFCEZRu8AU72wOzKBiFunsme4KRZYz/owPRDj3j7aPeo8jtJZNqMTZix5m7R4/bL/FavVH
	z5MqnIJE/+BZp+CA==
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
	Nam Cao <namcao@linutronix.de>
Subject: [PATCH v2 0/4] Clean up pagefault perf sw event & tracepoints
Date: Thu, 10 Dec 2026 15:30:58 +0100
Message-ID: <cover.1796911662.git.namcao@linutronix.de>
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

Hi,

This series is motivated by multiple rejected attempts in the past to
add the page fault tracepoints for arm64, on the ground that each
architectures should not have to call multiple different tracers (perf
sw event, tracepoint) consistently with each other:

https://lore.kernel.org/lkml/554038c996662282df8a9d0482ef06f8d44fccc5.17459=
99587.git.namcao@linutronix.de/
https://lore.kernel.org/lkml/20260520045524.75670-1-jbouron@amazon.com/
https://lore.kernel.org/lkml/20251013035532.1793181-1-balbirs@nvidia.com/

A common helper was suggested which would call all the tracers. That
common helper already exists: mm_account_fault().

This series move the perf pagefault sw event and pagefault tracepoint
into that. This simplifies things, and also make the tracepoint
available for arm64 and other architectures.

Nam Cao (4):
  ARM: Add missing linux/string_choices.h include
  ARM: Pass unmasked fault address to handle_mm_fault()
  mm: Generalize PERF_COUNT_SW_PAGE_FAULTS
  mm: Generalize page fault trace points

 arch/alpha/mm/fault.c      |  2 --
 arch/arc/mm/fault.c        |  2 --
 arch/arm/mm/fault.c        |  6 ++----
 arch/arm64/mm/fault.c      |  3 ---
 arch/csky/mm/fault.c       |  3 ---
 arch/hexagon/mm/vm_fault.c |  2 --
 arch/loongarch/mm/fault.c  |  3 ---
 arch/m68k/mm/fault.c       |  2 --
 arch/microblaze/mm/fault.c |  3 ---
 arch/mips/mm/fault.c       |  2 --
 arch/nios2/mm/fault.c      |  3 ---
 arch/openrisc/mm/fault.c   |  3 ---
 arch/parisc/mm/fault.c     |  2 --
 arch/powerpc/mm/fault.c    |  3 ---
 arch/riscv/mm/fault.c      | 11 -----------
 arch/s390/mm/fault.c       |  2 --
 arch/sh/mm/fault.c         |  3 ---
 arch/sparc/mm/fault_32.c   |  3 ---
 arch/sparc/mm/fault_64.c   |  3 ---
 arch/x86/mm/fault.c        | 18 ------------------
 arch/xtensa/mm/fault.c     |  3 ---
 mm/memory.c                | 15 ++++++++++++---
 22 files changed, 14 insertions(+), 83 deletions(-)

--=20
2.47.3

