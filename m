Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803930;
	b=tCiSnbulkXBf3LYfSCqYewEJyE3DreFBgKzHOfURfDyaMj7e78Ll8HwtsDL4xXmcxVpK
	 grZiyTQE8tLVyz9lEyj0OUhhOtKXoP5yC/ZLYxFeeFavm3sTJVqEW6ZEMMdzeISGwFXd4
	 ONzDMYVDI3du0ZK/LseqjdJf5mW0d2Vrw1UJ3Hqy6FO41vlihRyjqT/F4rMXzfLhr96Ma
	 Xc7h8F0repEJ9nuvQZwgl6s3+izvBVf+P1cGd+e/YnXxSmbQSzCpQ3QXPmnJq2Bi5UvJT
	 mA/Imfe/wDmc+F4MJb4Bh1XkjnU1ZoiSh+rKIG8vMrKdaMZKDaiSu/EViq3uNGqfy9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803930;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=OETnjmqbS7QjQUuLFqDb4H4Ne1ANjfMZzDauUc0PzF4=;
	b=L175vu8nbUvGmXnzcG9voPLhTIY63ICjeI6gkJwGY/C0/UDGJbFSbwWfInAORS5YorKe
	 sw8xfpQlTik6ApPZxJnPds9j0tt58TUTyPbtyPKbHfBvVT4P7Y9w5xDGLxoz3ea19BN/j
	 H1qTN0NYJQ/+3bBord2kzr1SGlxWzGkIYQ1aBoQiHd61K+pqUlkMhWJILe6aM1Qgxyfxf
	 Jb42jd10zWyh/9gTMr9quKuWkPXz9KHk1yvz2Tx6BkJibqUc15LhiN/ECEXuyPCAaD3i0
	 lFDSSU7zRsuqM6Hgw8p2a+wT62otB/juAKrs+b/BvtJ+Epvj1PdoyJO6xEtpRm3to5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PEyNyN/y";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DAAE606A681;
	Wed,  9 Dec 2026 08:12:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PEyNyN/y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D24DB1F00936;
	Wed,  9 Dec 2026 08:12:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796803929;
	bh=OETnjmqbS7QjQUuLFqDb4H4Ne1ANjfMZzDauUc0PzF4=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=PEyNyN/ybqL+TGDVEdGE9aiGaz5A0EhpVOPk/YvehtQAYgm2nYh/05hpVfyHFVdOT
	 S2z4PQMtGz/iH6DiD+2YQTMXYbPAuZ1ezHqAlCdRKKab0nGMftROjhMs662OnOReVQ
	 ZQfYo2RW8e1hn2Nl8AIMIjCT8Br5m5l1VruTNAvLAxOdPVOt7QpAH91TSMQZi6wg1s
	 0IJWD8PVdPDwSSosw6VcoW1ys7VYKIos6C6l+E7y/3WrkS7JI9WnUVADokMmFDAOfY
	 +SQSZrCOV3mjpMtLq3w3RXEgxXh/3P1nGbXR1RIBq+LMT7LlubzLWYnlBlQp77VQGd
	 5E5SrZ0vEvOnA==
Date: Wed, 9 Dec 2026 01:12:02 -0700 (MST)
From: Paul Walmsley <pjw@kernel.org>
To: Atish Patra <atish.patra@linux.dev>
cc: Will Deacon <will@kernel.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
    Anup Patel <anup@brainfault.org>, Ian Rogers <irogers@google.com>, 
    Rob Herring <robh@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
    Mark Rutland <mark.rutland@arm.com>, Jiri Olsa <jolsa@kernel.org>, 
    Krzysztof Kozlowski <krzk+dt@kernel.org>, 
    James Clark <james.clark@linaro.org>, Namhyung Kim <namhyung@kernel.org>, 
    linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
    Conor Dooley <conor@kernel.org>, linux-kernel@vger.kernel.org, 
    linux-perf-users@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v9 11/20] RISC-V: perf: Restructure the SBI PMU code
In-Reply-To: <20260807-counter_delegation-v9-11-58658104e487@meta.com>
Message-ID: <4b351dd5-6452-f2c1-bda7-0eac1f46a4d4@kernel.org>
References: <20260807-counter_delegation-v9-0-58658104e487@meta.com> <20260807-counter_delegation-v9-11-58658104e487@meta.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Fri, 7 Aug 2026, Atish Patra wrote:

> From: Atish Patra <atishp@rivosinc.com>
> 
> With Ssccfg/Smcdeleg, supervisor mode can program and access the
> hpmcounters and events directly, without the SBI PMU extension. The SBI
> PMU extension is still required for firmware counters. Restructure the
> existing SBI PMU code so the hpmcounter/event helpers can be shared
> between the SBI and the counter delegation paths that follow.
> 
> The driver, file, module and Kconfig names are intentionally kept
> unchanged to avoid backport churn and userspace breakage (module listings,
> udev rules, cmdline options).
> 
> No functional change intended.
> 
> Signed-off-by: Atish Patra <atishp@rivosinc.com>

Thanks, queued for v7.5.


- Paul
