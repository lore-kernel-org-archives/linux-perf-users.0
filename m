Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427423;
	b=4YHsF/O3AGOUd1qL4XLA6vp5kZawfU1HXpHu1zvwyXOh+AueUFDGVf2ce3DpFYWjmDyV
	 JuQPeVQEiHcSUd+SJQs8Ns4pZcU+N0YsdGFeYVqrgsTJpYGiSVeNh4+nx0oigsbm87A1y
	 59FQzzNAGaq6dU81hx7Ji2Zamo9d8coIYMRg17G5lpveYanc2zp77xmLRzQa0CRIMbG4D
	 5Cbm93DV54hFp9OA3bs/oQQa73iQ7XZY2Ao3i7zQn87kA2vO6HdLGcRGQS7qa3BDHmAgQ
	 bGVLKTUMKeyv0DCoH/aTLRZsV6hy53jRrvFcY6mHfL7CtCLWfy3sdUnVBcx68Xi7gvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427423;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=JnwoWaHM4dZTjYASTNqH7cEm+OFj/gM1hkSr/zsg/Sc=;
	b=ye1nqzITMHnf3aGZeYQGb1yrmmw312+vPOu2JtUiI/etZFgS7Js6y3zizsp87eGopTcw
	 DmDlwrVhetAm/sD/tRe0iv2hcsNEWSumNepYpbpw4zvEGe8iZituGcG2yFeSbo+ZB9PqB
	 cKt/H+lkMW6eKJ9njQ0LGf0H+FAdpwvVYUsnHet+5IePx9oAEBBaACv/n/PvcSzNtEaMd
	 f//le7kWM2TFRRrA3hGHSJF0CAYRA2wLmtv6hvQGO8EasT4OEeOn4snz4XBb1Otd8RxNI
	 cNYijIZFLEZ58WKckjk+If4w6MA7xYBs2RqNtWQnACXyFIPf5VX1+BC28MvW/xhaLLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZpD1wctS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A68B606A322;
	Wed, 16 Dec 2026 13:23:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZpD1wctS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F3191F00936;
	Wed, 16 Dec 2026 13:23:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797427422;
	bh=JnwoWaHM4dZTjYASTNqH7cEm+OFj/gM1hkSr/zsg/Sc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZpD1wctSVhqiVdvxBe10UFwRYzsAD+GjFKhS7WyUatUrvsUIeefB+v4t/cNi1/Pzg
	 KDQG8kmbXYpA/mtCJ6njOTYU74RE6y3B7qONkfpgp440vb3sxjyfoFyw/i+IeVbf0v
	 PTWY3gAL6Fb//66CeMFj721BUVzi2jUCZuaX7cSGonoM//fLvB7Wqn2WL/97r1H1uP
	 eATBtwOv+RKPwut+vLhmDoqF+ksbunYN3Znp7A0Gef63WCAW7Fhf/5GzhETzJmdU5C
	 C6ZL3IrStt58Y4G+esV5+GxpJ8SRcGQ9JpXy9zVMTXbt+TPlJkVUaQhURQkT7z1qR3
	 /CsJV0LXbNpnw==
From: Will Deacon <will@kernel.org>
To: Mark Rutland <mark.rutland@arm.com>,
	Robin Murphy <robin.murphy@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	Colin Ian King <colin.i.king@gmail.com>
Cc: catalin.marinas@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	kernel-janitors@vger.kernel.org
Subject: Re: [PATCH][next] perf/arm-bmu: Fix spelling mistake "oveflow" -> "overflow"
Date: Wed, 16 Dec 2026 13:23:33 +0000
Message-ID: <179742573989.3076934.2367433035665290716.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214200600.404230-1-colin.i.king@gmail.com>
References: <20261214200600.404230-1-colin.i.king@gmail.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Mon, 14 Dec 2026 20:06:00 +0000, Colin Ian King wrote:
> There is s spelling mistake in a dev_dbg message. Fix it.
> 
> 

Applied to arm64 (for-next/perf), thanks!

[1/1] perf/arm-bmu: Fix spelling mistake "oveflow" -> "overflow"
      https://git.kernel.org/arm64/c/fc8675a71f59

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
