Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999482;
	b=RZcrHlw6h27eq9CXF/g9yHke+KPM2PJV9+lxeo79zmYKT+2madPlHVtTKNjRWkNM+XMC
	 2hiVmhaufuwzrCmT/5QBTp5X5h7Kr8eTGxYylmV+pI4x78YrPz09+uSxvCtBEKE12J/iF
	 ZL83Rz2PuUvKFTt6VwmT+9EslN+T3YUTXnultMw6OTAvwoJt5oCR+lnI6ZRmzz4F94gVV
	 2w9+1LWx37agJF69Q3juUp4hPjaFxKpcr9gQJmSX7mz2DxWz5UIdcRAke4HSK09nJjvOA
	 0iRKKkSZK3f5hffGu42FYwWhtVshxP/zChU983nW/irLE+6FGJ5tdvXn273j+fqVJwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999482;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=b9jhYpgvhcxh8XQcwMfzmKJYwz8itYvcEXqNmTSgJMA=;
	b=zgTYRREPUfHSKW6hNUw89FzeSrzD8DPfls9DuKP3hMnv5JIRkcbkMzj7FrahtrHvi7HG
	 Ob/kugqmXVopg3EMJ8j6WdnJKOEKcBH1EUqGEU0XZhbWMTdsccI16asS2dx6cJJ8EAe/X
	 WoBX4oJtZCVc9cM32V5XHIQ+fgK6iFC8xpUVr4wKWxYDWtVUg9QbaA9m0DosP7IUtZZxw
	 Ztuc4MLqS5cJrXFeArnjIB99Q4IWsYkYuQCojzdKql5ts1nPmqVjRMGWVhxFv6fA0eQmb
	 T4SSNv6/9eqZfmTlYfaf21VVbZ4OtlClvLGwN9670geV8lwVRo8e1wKfRJMA7YG1SKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZjKEtahD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39FD5606A31A
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 14:31:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZjKEtahD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2062E1F01566;
	Fri, 11 Dec 2026 14:31:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796999482;
	bh=b9jhYpgvhcxh8XQcwMfzmKJYwz8itYvcEXqNmTSgJMA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZjKEtahDFKI1uc9Ea++RUfqYBTWLCR8id0lLB0Nv0QOhrzcGJLV7U4dUdSp+y2/eR
	 zSt8NQdFBySA2PjFfeBODjGsfzBLUgR8lmzt1JkoyFe3n9oAQ074Tndxa+Ha1Dq3jr
	 WKlWWq2Tf6UgXxzCecTgmv/xrSX5utbpvTv3AqMlIp5FWc0woeQbYJkE1G7+9iwJh9
	 sN/tTl31Kc9rb9lIxlBsWICzopSyxG3qyzWKsAo3s7AfwB6XkZqnWJxdAByUA+sM9l
	 OALyuySJTZ+NsHqLkSeOXbERGmKhuhuhDeUpZRe4rZevG7LdeeslZtYNu5rGMSq717
	 5V3iwLf6ZXgmQ==
Message-ID: <sashiko-outbox-263689@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/4] ARM: Pass unmasked fault address to
 handle_mm_fault()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nam Cao" <namcao@linutronix.de>, "Steven Rostedt" <rostedt@goodmis.org>, "Masami
 Hiramatsu" <mhiramat@kernel.org>, "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Ingo Molnar" <mingo@redhat.com>, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, "Namhyung Kim" <namhyung@kernel.org>, "Mark
 Rutland" <mark.rutland@arm.com>, "Alexander Shishkin" <alexander.shishkin@linux.intel.com>, "Jiri
 Olsa" <jolsa@kernel.org>, "Adrian Hunter" <adrian.hunter@intel.com>, "James
 Clark" <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, "David
 Hildenbrand" <david@kernel.org>, "Liam R . Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, linux-mm@kvack.org
Cc: "Catalin Marinas" <catalin.marinas@arm.com>, "Will Deacon" <will@kernel.org>, "Justinien
 Bouron" <jbouron@amazon.com>, "Russell King" <linux@armlinux.org.uk>
In-Reply-To: <4ce48b881d7730ba98140085dbd6cbae4b8ed5df.1796911662.git.namcao@linutronix.de>
References: <cover.1796911662.git.namcao@linutronix.de>
 <4ce48b881d7730ba98140085dbd6cbae4b8ed5df.1796911662.git.namcao@linutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 14:31:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ARM: missing Fixes trailer for commit 79fea6c6548e in
  do_page_fault() fix
--

commit 9da487d0777731867998d18f786a4dfc46ea759f
Author: Nam Cao <namcao@linutronix.de>

> ARM: Pass unmasked fault address to handle_mm_fault()
>
> It is not necessary to pass the masked address to handle_mm_fault(). None
> of the other architectures do that.
>
> More importantly, this causes imprecise addresses to be passed to
> mm_account_fault(), causing PERF_COUNT_SW_PAGE_FAULTS_[MAJ|MIN] to report
> the wrong addresses.
>
> Pass the unmasked address to handle_mm_fault().
>
> Signed-off-by: Nam Cao <namcao@linutronix.de>

[Severity: Low]
This fixes a regression introduced when ARM switched to generic page fault
accounting in handle_mm_fault() while still passing the page-masked fault
address.  Should this include:

  Fixes: 79fea6c6548e ("mm/arm: use general page fault accounting")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796911662.gi=
t.namcao@linutronix.de?part=3D2
