Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796714607;
	b=wBgq6FlUz9oMZQYTHTgwGwJkb0pKXrJYs9Dx45gOv3K2+HFTx78bwrpRzLlKXLN1kVrS
	 xDskT+vgcRnqddeBW1PNfZLDI2m+RxOqStOX4KJTdXnb+sYcPNfL6YZHqaPQdAvqHd/yH
	 jHXMoymB8GOjgvwERdYJY5H6pxsOtT/jMXo9NtP/Q6HQtKWhLtF0cO7Qvf1f1IkBpkxl1
	 qWagELBQBq31If0Fm9MuvXqZVF3d1xvmkKEpEW6ohTOpbYHvxk5ZPRk3jvWDpHi995M31
	 tJFLrUv6QELNe98Vm/ZqzBfD9tapYax1ew/j3agN/3uS4xlUr3kup2Aj3rCRBWUGbig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714607;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=600BR/+i2Sp/yZVnjRygI288/ADfqjBbVcG4RvLBCHQ=;
	b=eD6DAdW74kgRzxuz3WPTXTGgEW/qCOuD96udfdBvy28o49LLF3/wwGOFwAsN/fvFSrt6
	 UAP+Shpneoz/D6c4gCbDJJIlHkgXT9rEExC4X2aOfrRla3rUDtW1ea4D4oUnLs+Lut4Q6
	 rg1MLzi9obsi6RTdzSj6ocP1BntiP6otfdwzEQGrxvyH5H/2TIcxff7p/m0NPKOfyfHVr
	 IafaTR/PFjJa4IjYcq7Oc2LBriPBoFfo7FxQ64BuWP1TXHG859D6kSuSpNL5ukWO03J9O
	 t3XNorN0VUkSUpXV+o0tVlT5Uuauy4T6HWj/dP1NxBddvVHAsUNu/mMsHhemFivj4Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g5VtR0cq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 939AD606A31D;
	Tue,  8 Dec 2026 07:23:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g5VtR0cq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA9D21F0092B;
	Tue,  8 Dec 2026 07:23:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796714607;
	bh=600BR/+i2Sp/yZVnjRygI288/ADfqjBbVcG4RvLBCHQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=g5VtR0cqp620sezZy0Z4uhrhy7guv/ToCUY7gnSZ3q82HgeXUIg1ZR9rJSf1kMiov
	 t/PiefrOYpJNcaXnKQax99AA68HxeXkY/EKianuBNVm9GUOh+JlGULNwI28Od81w9m
	 lRPWCYrmZSYa5Nuzt9xNFXS+zLhuf8BebUQPl2bY/PwPH3mwqqY5gEWglIq3RIeLPg
	 EuNrZbW6PPziA82VD24wLWtutY04rG9/Xz2X5M7P8RmEbpx3SqUQXBqIZXrqob42c3
	 SD621OHlyEt+ZUQ0iHb2kEIZWytSGQyNWvYkPqKYkeoQ3sGda6yA3LU8yuF6ngvdRn
	 VR3mh2VmXS+qg==
Date: Mon, 7 Dec 2026 23:23:25 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>
Cc: Ingo Molnar <mingo@kernel.org>, Thomas Gleixner <tglx@linutronix.de>,
	James Clark <james.clark@linaro.org>, Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Clark Williams <williams@redhat.com>, linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@redhat.com>
Subject: Re: [PATCH v5 4/4] perf annotate-data: Cache the per-instruction
 data type resolution
Message-ID: <axewbbaLf-4FC4lr@google.com>
References: <20261208042054.31225-1-acme@kernel.org>
 <20261208042054.31225-5-acme@kernel.org>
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
In-Reply-To: <20261208042054.31225-5-acme@kernel.org>

On Tue, Dec 08, 2026 at 01:20:54AM -0300, Arnaldo Carvalho de Melo wrote:
> From: Arnaldo Carvalho de Melo <acme@redhat.com>
> 
> Resolving the data type behind a sampled memory operand parses the
> instruction and then looks for the CU, the CFA, the scopes and the
> variable in DWARF, all of it a function of the instruction rather than
> of the sample: a 560k-sample redis capture touches only 3,700 distinct
> instructions across the redis and kernel DSOs, so the walk is redone for
> every sample of an instruction.
> 
> Memoize the result on (dso, ip): ip is sym->start plus the offset in its
> disasm line, already dso-relative, and the types it yields live in the
> dso's type tree, so the key holds a dso reference and every map of that
> dso shares the entry.  On a capture of six instances of one program that
> is a fifth of the keys a per-process key needs, with the peak RSS 6 MB
> below it.  A saved stats delta is replayed on a hit, so that 'perf
> report --sort cpu,type' and 'perf annotate --data-type --type-stat' come
> out byte-identical to the uncached build on the multi-process captures,
> the kernel-only i7 capture and the redis one.
> 
> The lookup runs before the debuginfo reload and the disasm scan, so a
> hit skips them; a final no-memory verdict and the lock-prefix alias are
> cached at the sample ip so those hits skip them too.  On the redis
> capture - userspace and kernel samples, perf mem record on i7 - the
> per-CPU data type report goes from 20.0s to 7.2s and --sort type from
> 4.8s to 4.0s.  The data type profiling tests pass with and without
> REFCNT_CHECKING=1.

I'm curious where this speedup comes from.  What is per-CPU data type
report exactly?  I thought (dso, ip) is checked only once, so I didn't
add a cache for the results.  But if you have multiple events and they
have samples in the same location, then it'd hit.

Thanks,
Namhyung

> 
> Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
> ---
>  tools/perf/util/annotate.c | 337 +++++++++++++++++++++++++++++++++++--
>  tools/perf/util/annotate.h |   1 +
>  tools/perf/util/session.c  |   1 +
>  3 files changed, 327 insertions(+), 12 deletions(-)
