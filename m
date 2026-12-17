Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524905;
	b=Mx39deHK69JRxiXY9RdG3G8Neup7/G3BRYT2r6Y4npsSjBZTYzi4HCCdh5nwe4wKryct
	 3umGmJ6bWz6GMWgyWlQhrKbN8lh2awBtWCsDE1+uc38fTxlxC2gH9YgCn10Tdlbg/cgus
	 7JxVpAD8iZc2H4hqgujkufnxm1DUzfFBhzCK7D0Yx1GPxWbPu/Oet8kjv3lfxIgvBIS2u
	 P+8duxei/6+Q3UNANuK3GCI84kG3HqUaVkEdOVmIynTI5i4h4q217Mfhfc1CVo0StxHsj
	 cvfJFKWTS68enkJhSGnc2IGryBiE19cWHCSajr37Tpe+UEdAmXHUWIZUKxGtfJyZMjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524905;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=mejEIVbL4yLPZOCYtEMGX4GDmujr2GFzds0qwIVZ19Y=;
	b=dBIwlOrkF+DhYnUlJnnoCwLGAIXkPEOyNDy/s/fZJw5EBz2WvTmZGF2xCDzeMqAz2lQu
	 bz/hFHdTe3Zbx7HIzOXoXQn4rXyPLKCoC5eUZsJQ0vhoVMupgXwczFtX4F3lnSvZ0U7Dt
	 /JDGdrdwgnBU3wDVAT/Gfk+pEf9ipAI95XBRs9BN23DAITLDx9H/38WQi1/5LRq9Yv7T+
	 gj4qCbEVKbaI+jjwGcwL0ocbIWUl0ti+MJBb8f1bKhQp6ZtV8n3QPs4bZqifGj2WD21vk
	 QDTK+qneFFGH6yYIXkPIHfWpf/Zj2Uu841EU0lJRDXI4rC92FwEUrd0i5IjLoVGE+Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PZPvqoyU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D626E606A31D;
	Thu, 17 Dec 2026 16:28:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PZPvqoyU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D8E21F000D9;
	Thu, 17 Dec 2026 16:28:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797524905;
	bh=mejEIVbL4yLPZOCYtEMGX4GDmujr2GFzds0qwIVZ19Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PZPvqoyUKDWCMzWmSCtXSI2m/yHn4LmJGEffqbw9QJPVgHz1tjuHMMesOu5NHtPFM
	 EobRQsntfCrw/0f/RE+FTEQa6+0+qhTPxgFJ4AWqtTug7Q0T3Imr85O4vrEQz8bL1S
	 /zn4ZfoX7HKoEG9PUx4UvWOpgcQNxJgRN3IUcJhANzUqJUIPvkSwvsd4JQ6zeeh0hl
	 AkzO2q1egSRly2IkmCfcvGBgRDddDsFA/AdToY/uBHCHooLJ+gvb+fEG8mOi3TUODU
	 9eWvcv/vt010p9WfZIoPowdOJ+rKb3yj54hEyfHsU40VI8debIu+MipArH6fWCGjNi
	 nBRGsaxwT2n2Q==
Date: Thu, 17 Dec 2026 08:28:23 -0800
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
Subject: Re: [PATCH v7 00/29] perf dso: Per-binary-type DSO data cache for
 lazy symbols
Message-ID: <ayQNpw8gkjS0cEOF@google.com>
References: <20261216210357.1287996-1-namhyung@kernel.org>
 <ayM7pgYnAnQ1eLXT@google.com>
 <CAP-5=fU17B7=ZZX4TDqFR1yVdpZcD1DtAzCqJVeFovdXaRfhxA@mail.gmail.com>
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
In-Reply-To: <CAP-5=fU17B7=ZZX4TDqFR1yVdpZcD1DtAzCqJVeFovdXaRfhxA@mail.gmail.com>

On Wed, Dec 16, 2026 at 09:02:56PM -0800, Ian Rogers wrote:
> On Wed, Dec 16, 2026 at 5:32 PM Namhyung Kim <namhyung@kernel.org> wrote:
> >
> > On Wed, Dec 16, 2026 at 01:03:28PM -0800, Namhyung Kim wrote:
> > > Hello,
> > >
> > > The DSO data cache currently keeps a single file descriptor, page cache,
> > > file size, and error state per DSO, assuming all reads target the same
> > > binary type.  In practice, a DSO may need cached access to more than one
> > > backing file -- for example, the runtime binary for annotation or trace
> > > decoding alongside a separate debuginfo/symtab file for lazy symbol name
> > > loading.
> > >
> > > To avoid interfering with the cached runtime binary, lazy symbol loading
> > > previously reopened, read, and closed the symbol table file on every
> > > lookup.
> > >
> > > This series generalizes the DSO data cache to track independent state
> > > per binary type and switches lazy symbol loading to use it:
> > >
> > > 1. Lockless type lookup and lighter cache locking (patches 1-4):
> > >    Make binary-type lookups lockless once resolved, switch DSO data
> > >    locking to a reader-writer lock to reduce contention, and include
> > >    related prep fixes.
> > >
> > > 2. Data cache state encapsulation (patches 5-10):
> > >    Hide DSO data status, size, and open state behind helper interfaces
> > >    so callers do not reach into internal fields directly.
> >
> > Ok, I think it's ok to merge up to this point.  Will address other
> > issues in v8.  Please tell me if you have concerns.
> 
> Sgtm. Other than nits, for 1 to 10:
> 
> Reviewed-by: Ian Rogers <irogers@google.com>

Applied 10 patches to perf-tools-next, thanks!

Best regards
Namhyung

