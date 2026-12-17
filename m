Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797481116;
	b=e1PlJVAYysTYdllA6EtxMSYr1eekyj81DRfwpXtyxNb48QZyAm5+QJ/0pivARfc8vlU+
	 c+9upK+orlFYDBi/TjGP0zKMJrG0tHNhcfGuUcmWN0SMQy6E21NM09E7QlW4yyHiA79Eh
	 zwGfIJH+gAIxlhNj8FciY5DLWOiF0ZLeJhKGrgQpunqN9aN+KBlr0/Q75RhZRUPFVfEEF
	 u8XI2VAy7G/AmElopodSf5MpKeTE4W3wf7VKThoNsXO7dJTHUpydTHb8E9F7mJgXtrfAO
	 oJ5hRW2EMgTba9a4WdqsLP3DY0n6YpgQp6WW7eVUun3jk99ec1saJg+LJHUTD3X1EoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797481116;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=uqaJrC49eFA+FE/EKIKmbsVWCynUM+lv3zXuGxS1EeM=;
	b=HEEjr0htiAxezOInyD5TeBug9SY2XE3IRr3+gKQEt05VfdQEMTuXLykvb0jYrNUXeYtG
	 MwC2HPvdoGe/HROtkB4+sny/vvZjEJQR9yMJSEQepES/pVMfDJDdGCz9r+De18eljaQPR
	 pRLoKOnbeSck9ek1qGw3n2nllUG2nee0IlYyLaVcsswrQZWqMebsu8SeZ06no1M+IV659
	 1Q26r6QwVS5pnmJrLP9KQMguo+PHtg3WolCMiYFvUliB5NpVAcwh9TalCKVTxHUlqJ33p
	 Q99sXPDZjG0DVxeWgHvw1A7FhVK2aXkU50cEp9pMl1AvTOvZGsN+LbOXXscjjwMjFxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nXNalXcB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83526606A31D;
	Thu, 17 Dec 2026 04:18:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nXNalXcB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C00B61F00936;
	Thu, 17 Dec 2026 04:18:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797481116;
	bh=uqaJrC49eFA+FE/EKIKmbsVWCynUM+lv3zXuGxS1EeM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nXNalXcBD3RIusbVYKtwMCxcDyVRYyI7PoJRNK2cmeKxwE0LCv6ky2Zn52+5TCjoT
	 ocBmbyQt0MNCvJHDAUcUkn8l8M3VcSXBtIjDn9ZOsNyJDXdtURVb2c/wmAuMwlFvRv
	 rYmrvUW2/DMmOnt1ExHoMxr4NRauwnaSxXG2Z6yKP/tc8vTWM6/jjMNCNFPAj3o4Jn
	 W/RGsBBleYm6QGvRr21E4/2V/4REwBKCzXeBv2ylUZvwQbgYz5CW2QAzmloNXQS5Hv
	 IyHXe46wrilu4wfQC/pOvscC0qEl6+4/CCnY9XmsbDSZ7il5qETuv10416B+PGozr7
	 UQixvUq2aCvmw==
Date: Wed, 16 Dec 2026 20:18:34 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: Ian Rogers <irogers@google.com>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>, LKML <linux-kernel@vger.kernel.org>,
	linux-perf-users@vger.kernel.org,
	Alireza Haghdoost <haghdoost@uber.com>
Subject: Re: [PATCH v7 04/29] perf dso: Use rw_semaphore for dso_data locking
Message-ID: <ayNiml14lDvKvfhl@google.com>
References: <20261216210357.1287996-1-namhyung@kernel.org>
 <20261216210357.1287996-5-namhyung@kernel.org>
 <CAP-5=fW8MVNkdv42nc9=5SEaHaSkaK_2qe50x0JqoCaKneG7aA@mail.gmail.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAP-5=fW8MVNkdv42nc9=5SEaHaSkaK_2qe50x0JqoCaKneG7aA@mail.gmail.com>

On Wed, Dec 16, 2026 at 06:47:01PM -0800, Ian Rogers wrote:
> On Wed, Dec 16, 2026 at 1:04 PM Namhyung Kim <namhyung@kernel.org> wrote:
> >
> > Add a dedicated struct rw_semaphore lock to struct dso_data and use it
> > instead of dso__lock(dso) in dso_cache__free() and dso_cache__insert(),
> > and add down_read()/up_read() around __dso_cache__find().
> >
> > Unlike mutex_lock(), rw_semaphore skips pthread locking when
> > perf_singlethreaded is true and allows concurrent readers in
> > multi-threaded mode without contending with dso__lock(dso).
> 
> nit: I think perf_singlethreaded needs to go, so I'm not motivated by
> increase performance reliance on it :-) Do we have multi-threaded
> cases needing access to dso_data?

Probably perf top?

But I agree that we need to measure the impact of lockings/atomics and
rethink about it.  Unfortunately most of perf commands still run in
single thread.

Thanks,
Namhyung

