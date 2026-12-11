Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999099;
	b=fT0aWdPiIE3jn8vFI6PWQFmOwdK8S1Yt333ZbPdhrRkdw13BGhi0rnAiha8y4OafxzFj
	 y4eNExtJj4v6ExiW3X/hf1C2GKoLxwFONPJyXGW9+biGBsdNu4Kfs9SeGO7pTlD8Of9bo
	 KafbxrNdRClBC2N+giBAUf0HJ5uG9WhSQAcJBNy9u41RdQWd6TFebvCUEYqdLZBUhyDQj
	 c0fQvX+dmYFlLumgxgPxEVHiLeP30aPpfNeuwKvfOSPivHgW5uU9KBz6hBO4tdeU4nFZp
	 4DYJR18ROVWPba+HdEil711UwWnbPuTyfU/CuoyiAqQrFj2zedX7Jxddx8iNa6CkYpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999099;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=byV7JF1k3p+ZI+wXtKBn9074Q5J92NqrBkFN3/ybNCE=;
	b=A0c7QEd9gKsU1uxk3WTUnFf7lJr4m7GbQNHuWPWTkx6KEETj7ovLK61YG3ToTIhTYOsX
	 omEB9lb2u9+NdX+L0td6F0cHEoeu3WbVOHa5uitqBFgVCKDiESqZrr0T+ZXir+gj2vxW5
	 XQr7IkZkvzA6h1E2o0ffk//GAZfTg7HZBsx0iaNSyNSITL8xl2inZqcTsvcnGRAAvRGKK
	 VeFgECnfvb6ujo19xb61E7bNyK7Hy/2jE8/+hFk1IBj5VbL5Cxr/2pAXSH+4vdR/toCnL
	 Tg2ONCjZNn0kEzaYm+z1S9AkDmy1sR9YXr7V7cTJi/PmUbUShsvHXhXJLeVALuNWL8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92C2F606A32D;
	Fri, 11 Dec 2026 14:24:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92C2F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id A66FD100417; Fri, 11 Dec 2026 15:24:56 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id 1CBC8C07CF; Fri, 11 Dec 2026 15:21:34 +0100 (CET)
Date: Fri, 11 Dec 2026 15:21:34 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>, Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	=?iso-8859-1?Q?Beno=EEt?= Monin <benoit.monin@bootlin.com>,
	Gregory CLEMENT <gregory.clement@bootlin.com>,
	=?iso-8859-1?Q?Th=E9o?= Lebrun <theo.lebrun@bootlin.com>,
	Fu Chao-Ying <chao-ying.fu@globalfoundries.com>,
	linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev, linux-doc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org, linux-hardening@vger.kernel.org
Subject: Re: [PATCH v4 4/6] perf: add MIPS Coherence Manager 3 (CM3) PMU
 driver
Message-ID: <axwG7qh4Xn0X22f0@alpha.franken.de>
References: <20261123-i6500-cm3-pmu-v4-0-5a9f5351688f@mobileye.com>
 <20261123-i6500-cm3-pmu-v4-4-5a9f5351688f@mobileye.com>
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
In-Reply-To: <20261123-i6500-cm3-pmu-v4-4-5a9f5351688f@mobileye.com>

On Mon, Nov 23, 2026 at 01:37:14PM +0200, Vladimir Kondratiev wrote:
> The CM3 of the MIPS I6500 multiprocessing system serializes the requests
> of all cores, IOCUs and the hardware prefetcher before they reach the
> shared L2 and the memory interface. It provides two programmable 32-bit
> event counters and a 32-bit cycle counter to observe this traffic:
> coherence manager requests, I/O and memory interface requests, AXI bus
> utilization and PDTrace statistics. Each event is refined by a 64-bit
> qualifier split into groups of bits (port, thread, command, CCA, L1/L2
> state, ...), where a request is counted when it matches a set bit in
> every group.
> 
> Expose the counters as uncore PMUs bound to the coherency-manager DT
> node, using the GCR block already mapped by mips_cm_probe(). Events are
> described by 'event' (config:0-8, 0x100 selecting the cycle counter)
> and 'qual' (config1:0-63); a qualifier of 0 picks a per-event default
> that counts every occurrence. Named events are provided for the common
> combinations and double as templates for custom qualifiers.
> 
> Every cluster has its own CM3 and its own counters, so one PMU named
> mips_cm3_pmu_<cluster> is registered per cluster found in GCR_CONFIG.
> A cluster does not need CPUs, online or at all, for its L2 and memory
> interface to be busy, so the counters of other clusters are accessed
> through the GCR redirect block from whichever CPU runs the PMU. This
> only requires the CM of that cluster to be powered, which is checked
> in the CPC (CM core STAT_CONF) when an event is opened: the counters
> of a powered down cluster are initialized lazily on first use and
> events on it fail with -ENODEV meanwhile. A cluster that Linux booted
> powers down with the last of its cores (CPC_PWRUP_CTL.CM_PWRUP is
> left clear), so when the last online CPU of a cluster goes offline
> its PMU is paused: counts are harvested, running events keep their
> state but stop counting, new events are refused; it resumes when a
> CPU of the cluster comes back. The counters are shared by the whole
> cluster: events are system-wide only, pinned to a single CPU which
> follows CPU hotplug; sampling, task events and the exclude_*
> attributes are rejected.
> 
> Overflow interrupt not used, counters are polled with 250ms interval,
> it is sufficient to guarantee no overflow with reasonable CPU
> frequencies
> 
> Document the perf interface, the event numbers and the qualifier layouts
> in Documentation/admin-guide/perf/mips_cm3_pmu.rst.
> 
> Signed-off-by: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
> ---
>  Documentation/admin-guide/perf/index.rst        |    1 +
>  Documentation/admin-guide/perf/mips_cm3_pmu.rst |  317 +++++++
>  drivers/perf/Kconfig                            |   12 +
>  drivers/perf/Makefile                           |    1 +
>  drivers/perf/mips_cm3_pmu.c                     | 1128 +++++++++++++++++++++++

the other parts of this series looks good to me, as this is touching
drivers/perf I'd like to get a Acked-by before applying it to mips-next.

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
