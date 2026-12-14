Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238128;
	b=TF2+kOQXnjOq0s6//xHP4Lz93yuRf1qDDvrEocZ+Gq0s/JWZsWKceouFHRUp9my8Hj3e
	 Ixoa9+6rf7W1nMofmR6ewSJBIWFrbpaKAKGmIZgg4dwr4Y8mcUT2gG2Ng5MOM5aaD4jVs
	 zeTklwN/iuOeMQRSoGEiAxvr6hoykcCdi257qAE4vRSujMkrYygIm4Uo7jf+/q3ob7cu2
	 B1FuXJXuei91+M2u4BeqYh2f40CVVmY9cP1+oRWPP6uW9rcTsLaSGmmsiBJ+HC3WL/nwl
	 2c8ar/ZZqJZm8n6yRiPilO8zC9lE0vROCIfpEZNWLQxCmKGkhY34uYTItYivwmEroaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238128;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=RXSA3bX5Vv09wmf0TqwrhgsnW3MsRWz70xX1MkSohEQ=;
	b=FwUL46JkV4TpRQc1ij5m8PgcMoWcXy0QV7ysasasFPJpXsGAlVaz/afZPLJL7FElrIQZ
	 o+J+RWn5inaJiK8oIXdS7IGW7flNxhSNMYBWg/QKUog81miizZSPKXrhGZWY/KrocyW93
	 Siemc/kC12Wj3SWWB+nro70UTmYomQ6RBDzb34WSYoPtMXOnecDRTOsAU3oJ6d0rJ8RsV
	 hEN3Erek3nYDmLTEGV1u1IdPMZ0Cxu8tSj//fNZueP3DK91P1ah1csbmalSSYaWCpETK2
	 vJVQFi5npZ8qnUUdWRxq4jHbW7O/iyAgxgsFAhHT8QTEuKIXnmGkyQMjvxO55vpvxmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=hNRSQFAn;
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EF36606A32C;
	Mon, 14 Dec 2026 08:48:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EF36606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=hNRSQFAn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=RXSA3bX5Vv09wmf0TqwrhgsnW3MsRWz70xX1MkSohEQ=; b=hNRSQFAnmq9VIpkaSdWSFusGLZ
	5NiW9yiWXd2tjr/79R4kXd81Us3x7DkEmN7ePgUBwGNIA/r05nXWREWeMzckTUalV39P7+yrzSClP
	XPTwLa7KEwXkXWvqbg/uFJ4H3t0uEof+mwP5YQ7yGXitpgQZZaKBVczBfkc21pDdVyJi46COR7JIK
	ph+icE8vsRzTA7Iw2H7f2S87M9G3+zyHMvwEGgFIahEOafxHzyuHzTYT9RkNI43a5fHVYfO46r/zW
	Oy7ZlMisBgJFRqUJRNx+PXCxPdaBCLNZwMU41bP489N1GnXD9b127up9Sq2Q0IHFAfTFmi/l/57Nu
	cSa34OEA==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1jh-00000004R81-2Sgp;
	Mon, 14 Dec 2026 08:48:45 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id A5423300454; Mon, 14 Dec 2026 09:48:44 +0100 (CET)
Date: Mon, 14 Dec 2026 09:48:44 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Uphold Justice <justiceupholdyqm@gmail.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org, Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>
Subject: Re: perf/core: PERF_SAMPLE_RAW can overflow the 16-bit
 perf_event_header.size
Message-ID: <20261214084844.GK2668804@noisy.programming.kicks-ass.net>
References: <CA+TLk-4W+GznSHwrKKRXvQ-U8rqax290BCoJ=Qa7WwuykbTvpA@mail.gmail.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CA+TLk-4W+GznSHwrKKRXvQ-U8rqax290BCoJ=Qa7WwuykbTvpA@mail.gmail.com>

On Sun, Dec 13, 2026 at 11:41:28PM -0600, Uphold Justice wrote:

> Reproduced on Linux 5.15.0-198 x86_64, root with CAP_BPF/CAP_PERFMON:

Nobody cares about 5.15; lets assume for giggles, that this is still
relevant upstream.


> Options:
> 
> A. In perf_prepare_sample(), clamp or drop oversized RAW samples the
>    same way AUX is handled, and mark the record.
> B. In bpf_perf_event_output(), reject size > PERF_MAX_TRACE_SIZE (or a
>    dedicated PERF_MAX_RAW_SIZE that fits the 16-bit header budget).
>    This restricts the existing BPF output API, so it needs discussion.
> C. Add a final header->size <= U16_MAX check in perf_prepare_sample()
>    as defense in depth.

A and B together make sense IMO, B is proper feedback to the BPF
authors, them giving exceptionally long output is pointless since we're
going to drop it on the floor anyway.
