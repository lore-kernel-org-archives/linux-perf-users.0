Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797048313;
	b=E0bA0OHifto4t1xuG6FaFlXl0jiEpUgZsRqb0R27NXbbCMoayCFEOlawNa+0QDYLphBL
	 +KTdlnjcxUHnsHZNlrvp0bXuUGhndtyJqKcNbOjlPykVd2Nl6+IaCHzk95j5WIXFmiA/y
	 4RcfllgupIXVhKQlVqzuHVNHzGoocL32O188AQjRwT4FaVkiQCsZXpMcG1xBec5KkxPxK
	 +bEkiJj0pZSYeICXbMbv7erUc0QPa/MCpdr1huvaV7LU+56ADlNDpulEf1YCr3EQUGBkT
	 z4xfzAYRAYWBCHR8/RkGb01v1yiSB1/ujUW4DDJNJWARtDtNwvhqe7weA5EIJhI26Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797048313;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=YdaC1PhDowZnEOWSPnOTz7i/nHAcmJnFo5B0pyyEcS4=;
	b=XIU5OrbCSCY5sGAv1qP6887z/qtVfD+Py5NVRMRI653d3VXMq+Ru8jJFL5bJnjnwTrij
	 eUNrUUrAmDLABoyt/Vd2yr3GR98vMu8xwwvhgbE/uOEBsQE2UfpcgO7Y6fL5Njb8agB/8
	 GbBncGLYLp4Dh7rw2vZd4L2Sd8yHlMNtUdTWXN0EfZCRsZbdPsX8NmtFsQSWcuuOsSxmA
	 Qhhr927ky0zCxVMp+osSlcnOFw6D/CdTVyyNmeiOKfrhSXUU8K/IityrHW9RICfjpH4uS
	 +Pmu8j5P14U2yPrfZZZFtS6NfKWAJQMVIN/tVWmVaRhHpRcFuK/r/WnMD8gS/Z7+Njw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oFvhMtLa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13016606A31A;
	Sat, 12 Dec 2026 04:05:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oFvhMtLa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB3B11F01568;
	Sat, 12 Dec 2026 04:05:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797048312;
	bh=YdaC1PhDowZnEOWSPnOTz7i/nHAcmJnFo5B0pyyEcS4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oFvhMtLaW9MytZxYxjwM1ejhEVZAKGAhMYgQ0eyLuKBBdcmTHocyPcOa9WFcZj7Ly
	 CnJbK3L73dxQ8wBMUmL38GyeYThFfIPfXw+U5eNcZ33sKz9E1i8BfCJ8AVxgUfIqzO
	 UmeBD3LxoEDWHH4L4DvR8LE2ZA2LORDV+N8EY9kTmmjE+K+I5PAKV2E6RMr5cRQdTB
	 ndpk/ISeK7YIxlB5M7Orbx8wLXVBXw+Z4N1ytJLmoV6LMqAJmjzsXiFgv+fJbzpn5L
	 nVqMq/LkA9hx3V/6gmZ/kwJ5OgnZCJIFhvA0IX+IBlLGKIEpMvy54RELXvyngsNYOd
	 eRZaMPl1euC6A==
Date: Fri, 11 Dec 2026 20:05:10 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Cc: tshah@linux.ibm.com, acme@kernel.org, will@kernel.org,
	bwicaksono@nvidia.com, john.garry@linux.dev, james.clark@linaro.org,
	mike.leach@arm.com, leo.yan@linux.dev, peterz@infradead.org,
	mingo@redhat.com, mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com, jolsa@kernel.org,
	irogers@google.com, adrian.hunter@intel.com, sauravsc@amazon.com,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] perf vendor events arm64: Fix Tegra410 load average
 latency
Message-ID: <axzH9rxSby8aHVRY@google.com>
References: <86ae7229-cf9f-4aa3-baca-4bf7b1f48be4@linux.ibm.com>
 <20261210093911.1253232-1-jiangtianfeng@linux.alibaba.com>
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
In-Reply-To: <20261210093911.1253232-1-jiangtianfeng@linux.alibaba.com>

Hello,

On Thu, Dec 10, 2026 at 05:39:11PM +0800, Jiangtian Feng wrote:
> On Thu, 10 Dec 2026 13:31:01 +0530, Tanushree Shah wrote:
> > The change looks correct to me. MEM_ACCESS_RD_PERCYC counts only
> > outstanding loads, while MEM_ACCESS also includes stores, so
> > MEM_ACCESS_RD is the matching denominator.
> >
> > It would be nice if you could share the load_average_latency results
> > before and after the fix, if you have them. They would be a helpful
> > addition to the commit message.
> 
> Thanks for the review. I ran a before/after comparison on real Vera A1Z
> hardware (NVIDIA MGX VERA CX, dual-socket, 352 logical CPUs), using a small
> load generator that produces pure-load and pure-store memory traffic.
> 
> Measurement conditions:
>   Kernel: 6.6.102-cbp.git.7dad66dcf.an23.aarch64
>   perf:   6.6.102-cbp.git.7dad66dcf (with the Tegra410 vendor events)
>   Events: mem_access_rd, mem_access_wr, mem_access_rd_percyc
>   Load:   64 MiB buffer, load-only or store-only loops
>   Runs:   10s and 60s; both durations agree, so this is not sampling noise
> 
> Average load latency in CPU cycles, computed with both formulas:
> 
>   Workload    old (RD_PERCYC/(RD+WR))   fixed (RD_PERCYC/RD)
>   pure load   2.7204 / 2.6743           2.7412 / 2.6923   (10s / 60s)
>   pure store  2.5791 / 2.5482           2.7600 / 2.7246
> 
> The old formula under-reports load latency by about 6.5% on store-dominated
> traffic, while the two are essentially identical on read-only traffic. This
> matches the intent of the change, so the fix is doing what it claims on Vera.
> 
> If it helps, feel free to include this comparison in the commit message.

Yep, it looks good.  I'll add it.

> 
> Tested-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

You don't need to add this to your own patch.  We assume patch owners
tested their patches before sending. :)

Thanks,
Namhyung

