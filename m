Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797045128;
	b=yDZQU41Ld6mCESSFcCei0AvAx1WRXTdJRSih1LZ2zOMPVngHRUyjdJeORG/EdfPHk4l/
	 o0VrnpDQMvR9IlG//sf/46uIQaRzJmhpMGNlY6f1ZQkxiA1EM7sRL7ms/8k9Pc0nAcMbf
	 EnKvBGWMzMg6umlZo3JPNgIZ1hrJ4+VtXkHwBdmNBlZSQKPBEiQ2GBl+hzgPWVrLYcZBw
	 +iKF7LEDYH6xsO/0O2ILJFnRhXQdDjbYcJCAEPsvA4XdQV/awNuJ0MgtSocGUQ11VK790
	 Z+739fuHkeasLc7DnVuwQgN2jrAw+dgDBHSyaOQ1ys/7pss6RLHlPVEs708jZbObirg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797045128;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4dLhD24pbvQDZypdM0jV1gqxDlBdpbYFLYIYlxfL+Lk=;
	b=VIQulBC1sUUOEg0mXGiDdZOW486FdedOGxVSuOcwgiFJaxWxLaUFoMlDpt4bwa2hWSBw
	 H1SK9UkePc9WxE4k9S7ApZszbNgah+YoCX1JQ3lj1cbF6vgiFRwjdmJiXgwd8LwQ0sn/i
	 FlwuTKgYlxe6/YV5wW8vPJDWIMJBwzG6pfdElNhIKdUINdzdNzHVV4ep1O+vRUqygezBI
	 EHzIsGE2go8ZYnUVO9UR2u15dF0LBbJhKsAS9gUcwY8ZTSzIx1N3azqtNT4SOTSljxc9T
	 lXRk/NEAObZBuzdCm1H9RTUEbwGkcM2tsQ3ASoenAennHD2uGuQuc0fSUg0eQw26JqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ii75G1Ld;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E42C9606A31A
	for <linux-perf-users@vger.kernel.org>; Sat, 12 Dec 2026 03:12:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ii75G1Ld
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30B481F01562;
	Sat, 12 Dec 2026 03:12:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797045127;
	bh=4dLhD24pbvQDZypdM0jV1gqxDlBdpbYFLYIYlxfL+Lk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ii75G1LdgZfrJMwQtzqSxyGPfiHSxJ/hUKOZlIyPJ3Exn29yr43f1a6An3vvzPYGz
	 +1P+Yx4ysN2fmZl+vRJs5DWMgO7o1VW1IwVRQ0QAmbxsNe7W/qcQsRL1u0yvlZ+ifD
	 P9Er82Q9qS4BKDS78Afbb7hdt/zeocEM4wF0563DpOSS1PORnuVmsEpJULSCD5nw1o
	 TgtRA9tCp40CLDf3AXSKdTq5yPSKN+Lsvb03PrRqS0EsBJIEThrO0Oz5JawmZkTdvs
	 2lGKCcf1nFMKsI+uaj+GbmROkcgvDB4oj3sAjCgh7stZ1evue/lRU7A8dv+2Yet9qJ
	 sMyCZBelMEKRQ==
Date: Fri, 11 Dec 2026 19:12:05 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>
Cc: Ingo Molnar <mingo@kernel.org>, Thomas Gleixner <tglx@linutronix.de>,
	James Clark <james.clark@linaro.org>, Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Clark Williams <williams@redhat.com>,
	linux-perf-users@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@redhat.com>
Subject: Re: [PATCH v9 4/5] perf annotate-data: Cache the per-instruction
 data type resolution
Message-ID: <axy7hZZjPCladnum@google.com>
References: <20261209204948.22110-1-acme@kernel.org>
 <20261209204948.22110-5-acme@kernel.org>
 <axocgWApEpGBLxDY@google.com>
 <axsOqa0cv4Qbs1OG@phoenix2>
 <axsPFL5ErArDzOKt@phoenix2>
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
In-Reply-To: <axsPFL5ErArDzOKt@phoenix2>

On Thu, Dec 10, 2026 at 05:44:04PM -0300, Arnaldo Carvalho de Melo wrote:
> On Thu, Dec 10, 2026 at 05:42:21PM -0300, Arnaldo Carvalho de Melo wrote:
> > On Wed, Dec 09, 2026 at 07:29:05PM -0800, Namhyung Kim wrote:
> > > On Wed, Dec 09, 2026 at 05:49:47PM -0300, Arnaldo Carvalho de Melo wrote:
> > > I don't understand why we need the kind.  Is it just for the fused
> > > instructions?  Then maybe you can just look up the previous or next line
> > > if it's not found, no?
>  
> > The kind is mostly for the fused case, plus the two other spots where
> > the sample verdict and the instruction verdict at the same address are
> > different things:
> 
> But please take a look at the patches at the start of the series, those
> are fixes for problems found while developing the cache, lets continue
> discussing the cache merits, but the fixes don't depend on it, so can be
> considered on their own merits.

Ok, I think I can process the first 3 patches.

Thanks,
Namhyung

