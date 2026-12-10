Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924436;
	b=OxpREzq74xMQrrifTMyTWLS9lucZfX1CsxjYlzLExfGX35Tygbueatr3rpy4qliY4RfV
	 UKDj2phmlC05o0r3M9Q2zxAEMonDhKycMdnsx5sARK7TI0Km/1YrGHMm/UCzqVOxlxqHY
	 zmVrzHL202hSHn6LCwnLMTeAJqeQOxT41bAJaZMaZvoIX6BMOleo6Fd8Z4FtFnmpY5Kk7
	 zHpdrpK8jJTHYJAO0rBU6CHfQgT/cEM2XIaQ3ItEKZlE5V/mAOx8sFElY7rHIPGp1QsPN
	 sauFnWlmOzF3BnLKvp+lnBEWLnhQYFguoIzZJf1bQRmiNbtytvjbpDmhptd/XyuFICQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924436;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=wO/eBIRx2y5YNzseDur19LwpzTYMZ35/061/7oiMGMI=;
	b=dOBE0VQPbhE6Avgy7hOk9aDLyysJ8Xu45squ4yNjMWnIERn++/HU51wLJnTIaLKMOhFm
	 dyW5ioSZAyzeID0FWB5yZUJ9TY4lBNgilIPbrnpxWb0cyqlMX+BhyKZFLeoIAXkJ0Cj3L
	 2C4sxtpc+WwyncN2Q2muvR6Qvxfe0z2g3By+E2hw84rcaASBouoB+3fV70gsH8JTo1RN2
	 /r+QVtdoKrcelLQvfoqD6HI+mLcIeBSew34ZKK1GQo/PosD2+8sHTEz8Efj6ggonHfH4X
	 rZMPMlpYFBDfkNRrdfG+QnTy0UY9x5Vejl5iqV4DD2sBKwh9BHH9KjAEGJZiiTrmgOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=MrF9dAvO;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=meVY9xnO;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 670B4606A31D;
	Thu, 10 Dec 2026 17:40:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 670B4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=MrF9dAvO;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=meVY9xnO
From: Nam Cao <namcao@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796924432;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=wO/eBIRx2y5YNzseDur19LwpzTYMZ35/061/7oiMGMI=;
	b=MrF9dAvOgOdXb3pysws9zG5At4t4p29OOEYWmHikckw49R/yirQFZq9meG5E4Jna5EeE0I
	Swhp240NWWIVVWXGW8xiRCXnQzxdZuB6vmvYtR7yS8PZ++YdSxx8hnN4AzunQ5wTb5+Iw6
	gIsfv1jUM4PCvEy2X906Eh+DrOKS6g1h7JROR/LjHKjbr+WGgLnHlCU7202b1iXGV+fKXM
	KdX65sMH1newApBsA6mQBUCXUt9PP7vC2n/r9JEQxqyNqVF2dVmaA9igGr+dEr7UgnOaQv
	5yuey6aYYTNacpbQWsDOSAiPtJ2zNl9Id5dGNY5PJvjaD/HpuFog6mXp2sOGYQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796924432;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=wO/eBIRx2y5YNzseDur19LwpzTYMZ35/061/7oiMGMI=;
	b=meVY9xnOd4Xc2sQU13ev1a8H84US3VNr1KvHWLlj+tOYFOgMiOygeqdqgQzK+fBplLOhGw
	nUbJ6WbJfoz7L8Bw==
To: Dave Hansen <dave.hansen@intel.com>, Steven Rostedt
 <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, Mathieu
 Desnoyers <mathieu.desnoyers@efficios.com>, linux-kernel@vger.kernel.org,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim
 <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, Alexander
 Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa
 <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, James Clark
 <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, David
 Hildenbrand <david@kernel.org>, "Liam R . Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon
 <will@kernel.org>, Justinien Bouron <jbouron@amazon.com>, Balbir Singh
 <balbirs@nvidia.com>
Subject: Re: [PATCH v2 4/4] mm: Generalize page fault trace points
In-Reply-To: <70c10e69-cd2f-4d33-ac16-08b5aee8ef6c@intel.com>
References: <cover.1796911662.git.namcao@linutronix.de>
 <3b14a1e19d418ecbb9ffe01c45f7b638bf374727.1796911662.git.namcao@linutronix.de>
 <70c10e69-cd2f-4d33-ac16-08b5aee8ef6c@intel.com>
Date: Thu, 10 Dec 2026 18:40:29 +0100
Message-ID: <8733s5t4oi.fsf@yellow.woof>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Dave Hansen <dave.hansen@intel.com> writes:
> On 12/10/26 06:31, Nam Cao wrote:
>> This slightly changes the tracepoints' semantic. For instance, before, the
>> tracepoints are also triggered on erroneous faults; now they are only
>> triggered for successfully-resolved faults. But it is unlikely that anyone
>> cares about that.
>
> I *really* care about these.
>
> This means that if the architecture code screws up, we can't see it on
> traces any more. Things like errata handling, spurious faults, or wild
> user accesses no longer get caught by tracing.
>
> To me, an an architecture maintainer, that's basically all the good
> stuff. It's exactly what I need tracing *for*. I need tracing as close
> as possible to the hardware event delivery.
>
> I can't tell you how many times I've used this mechanism and the
> *current* (before this patch) tracepoint placement to find and fix
> things.
>
> I guess we can go back and add a new tracepoint to replace the
> old one of this goes in.

There is plan to add tracepoints for exceptions entry & exit. I trust
that will satisfy your use case?
https://lore.kernel.org/lkml/87o6avj02k.fsf@yellow.woof/

> I applaud moving things in to common code. The intent here is great. But
> the implementation and impact makes me sad. IMNHO, this is a sign that
> there is too much arch-specific code between hardware event delivery and
> the core mm code.
>
> The current structure is backwards:
>
> 	#PF => arch_page_fault() => handle_mm_fault()
>
> It needs to be:
>
> 	#PF => handle_mm_fault() => arch_page_fault_bits()
>
> Or at least a _very_ thin arch-specific wrapper that gets to
> handle_mm_fault() as quickly as possible.

I am not brave enough for that and I will leave it for the MM folks to
discuss :D

Nam
