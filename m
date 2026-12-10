Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895574;
	b=jqv4BnBdikKj3Qz5rOL7C84TXVH82eQUlsKauz41SZsRbxKm2qCTirw2wJejSHUtdZw/
	 qm49s1qZUhznys81G5vppHr83PgRfvRwJVwrd+3pU+PD4zmIimhd8zFcvw2m5jn5JkSZ0
	 l2cRadmfftmjKaf7BBEUvrOFcpoy0fmqIeT1swO+uCP1sqBtvdna9xajDAv7Fm/BGMzAp
	 M6Mkfalx7xc0PMD3VI19QwEtjpMGBGjli4pImF6Ib750YhogPLEM/1zNNohwV17W+zs1T
	 qSCLDYJny3BCFhFzJyDe2xiyF2cL6jYi0TpKZ5G1TSd6A8efGd4cq+089wJ2bW0sSPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895574;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TnEEJLDQSckhB0QewY60Kl5tVnlj403hYOiXu1fDc4c=;
	b=ee5pRBb2pe7upbZSvBrIoraNHCX7xpLFBWBvZ4q1u+9G4ytFB7Z4cTE35WsN23X5JQ1p
	 Eh8X2mWVCgYPnxLHnxkFS2eMPW5mhRTkOH1cSL63IC3I7X2A3Fq7k7EQu2DZGKG674qCa
	 ylvGySsgLE80zD75L8yS/dQkAU+STmUDw2triWHesfpJgq2uh43gymz0KriVDIUmqiihL
	 5nidiGPMhegV/DYVpSRJazDRPT0Dz/svx/tB28zu20XZGZJlOFSNP75CLe89HQcfqykG7
	 9hFbGKjfy+Z9WCHUqYOCXDlQ1t/bInjADm0WwTtyfhbDKX9jHJfjMQ3qwWAPCMQAT2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=NnaYOH5g;
	arc=none smtp.remote-ip=115.124.30.124
Received: from out30-124.freemail.mail.aliyun.com (out30-124.freemail.mail.aliyun.com [115.124.30.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 763BC606A323;
	Thu, 10 Dec 2026 09:39:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 763BC606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=NnaYOH5g
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796895564; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=TnEEJLDQSckhB0QewY60Kl5tVnlj403hYOiXu1fDc4c=;
	b=NnaYOH5gCO4rqJUkLWHxF+LTkG5gJVQDhcVF/sFiOIUbVW3fw9RzStDoVB/s7zszh47vDqkzGtvCU6oqajYxQesJfWBypVqbg/OnpWSfsg78rO50vr9pDyWU5WH7KjlBvCJGVtP0+Pa/l+d7J0gtsHhN6mtwx1ayMufvNA47CVs=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R451e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=21;SR=0;TI=SMTPD_---0XGwGGll_1796895554;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XGwGGll_1796895554 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 17:39:22 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: tshah@linux.ibm.com
Cc: acme@kernel.org,
	namhyung@kernel.org,
	will@kernel.org,
	bwicaksono@nvidia.com,
	john.garry@linux.dev,
	james.clark@linaro.org,
	mike.leach@arm.com,
	leo.yan@linux.dev,
	peterz@infradead.org,
	mingo@redhat.com,
	mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com,
	jolsa@kernel.org,
	irogers@google.com,
	adrian.hunter@intel.com,
	sauravsc@amazon.com,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: Re: [PATCH] perf vendor events arm64: Fix Tegra410 load average latency
Date: Thu, 10 Dec 2026 17:39:11 +0800
Message-ID: <20261210093911.1253232-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <86ae7229-cf9f-4aa3-baca-4bf7b1f48be4@linux.ibm.com>
References: <86ae7229-cf9f-4aa3-baca-4bf7b1f48be4@linux.ibm.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, 10 Dec 2026 13:31:01 +0530, Tanushree Shah wrote:
> The change looks correct to me. MEM_ACCESS_RD_PERCYC counts only
> outstanding loads, while MEM_ACCESS also includes stores, so
> MEM_ACCESS_RD is the matching denominator.
>
> It would be nice if you could share the load_average_latency results
> before and after the fix, if you have them. They would be a helpful
> addition to the commit message.

Thanks for the review. I ran a before/after comparison on real Vera A1Z
hardware (NVIDIA MGX VERA CX, dual-socket, 352 logical CPUs), using a small
load generator that produces pure-load and pure-store memory traffic.

Measurement conditions:
  Kernel: 6.6.102-cbp.git.7dad66dcf.an23.aarch64
  perf:   6.6.102-cbp.git.7dad66dcf (with the Tegra410 vendor events)
  Events: mem_access_rd, mem_access_wr, mem_access_rd_percyc
  Load:   64 MiB buffer, load-only or store-only loops
  Runs:   10s and 60s; both durations agree, so this is not sampling noise

Average load latency in CPU cycles, computed with both formulas:

  Workload    old (RD_PERCYC/(RD+WR))   fixed (RD_PERCYC/RD)
  pure load   2.7204 / 2.6743           2.7412 / 2.6923   (10s / 60s)
  pure store  2.5791 / 2.5482           2.7600 / 2.7246

The old formula under-reports load latency by about 6.5% on store-dominated
traffic, while the two are essentially identical on read-only traffic. This
matches the intent of the change, so the fix is doing what it claims on Vera.

If it helps, feel free to include this comparison in the commit message.

Tested-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
