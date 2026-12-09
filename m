Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804600;
	b=IP+ey1imtzefDekjXcwbb/jo6oM7ucYY29A2nbFV2o78XGwv44vhQ7xnAkFmzJ5Tovnp
	 D8if1Lp2X2SNXZWWUZDoDHYpWDJQDa9pUEeTsvL3I6nQajQ2nZK6jq+6r/H7B0QPtPAWl
	 qH9Sn1QBnCuCSSQFUuh6FFEIGwstIJ/QkXGb92T/yiwezPCvbFFnMB6SFOIqg5YXRzKsm
	 w+3q/SmKjU3K3zvnS9MqVD2vVNhdC9uE6rdikrggFDQjbl3Ta4ojQhO9HU/WPL1y6hfuH
	 utITAY55dRMU/7ZUu9peVPSEzg8qtngNexeC/YYwFjhEehQD9kBfA4qbuADo0DcfrQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804600;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=gIMkxMO3QmYGdh0Pg+Il1paCx0EFsLmCtA0xbIyNY5M=;
	b=en7WOpL5HEiETDHGmIM1bvBGrhXAYalBhyq54mOjVE+BPeSSN/2HfqyaoPyToefZH99Z
	 5xs0vUTphm4cxNPZYBu1JOCsxzB2odaj+DW2SQQz+xgzHaH38pCHN84AX9nKnxlH08LT1
	 ANrN7y2O58HUOZoZRsNfRz2Gmzbkk/QHIQmnLU75sviGJhfq5u6NW5CKiKDjDCsrlzuQ2
	 GkpPPz0Pd04bXoDIWLxgHmH+R/gQ4qQeA+nC/ASO2WEhf7pLkrBNFAMczdp7mYf87qYOl
	 uco6G12h8PpLoO3JyjiX7Z8Kk5wyidQ2Zo3t0NsivdAi22UIHGxljP7zaNSKAR6dMxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=biq6mxja;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49EA0606A31D;
	Wed,  9 Dec 2026 08:23:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=biq6mxja
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18AE81F0092B;
	Wed,  9 Dec 2026 08:23:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796804600;
	bh=gIMkxMO3QmYGdh0Pg+Il1paCx0EFsLmCtA0xbIyNY5M=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=biq6mxjaK7XAiaUrcuwUKSG8DltRx5hv1iHqH7bOpSahh8Dg54ZLm72OGM6N7Uia1
	 eTNCyoZqz7dD+kph3MMYgrPEyw9Po82GjfSq2nKEZBRxCah1isxo4lhGE5MkYnrJII
	 vEpDDfKz4LRRHR6iRJRH5Gfoya69NX5ZyLsM1hxGR0FeWRl9I6ZFsZbv2Tcc7lKWEX
	 8yLb0L2z44j1tHt4UL7u/gP4ifhrIcJLGRAC1+gynwY9PIgorHrL4gt33zYFZIprfz
	 C5TNuCzaD+OQHKPKwa2D0tNkYZr5/X4ha2PxqEF9DJ1XXy68SQnaQbQ7SXWQP9bosz
	 5p3keHmmUmHyA==
Date: Wed, 9 Dec 2026 01:23:15 -0700 (MST)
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
Subject: Re: [PATCH v9 18/20] RISC-V: perf: Add Qemu virt machine events
In-Reply-To: <20260807-counter_delegation-v9-18-58658104e487@meta.com>
Message-ID: <538e0bc4-bbc2-c419-4845-66820c05bb00@kernel.org>
References: <20260807-counter_delegation-v9-0-58658104e487@meta.com> <20260807-counter_delegation-v9-18-58658104e487@meta.com>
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
> Qemu virt machine supports a very minimal set of legacy perf events.
> Add them to the vendor table so that users can use them when
> counter delegation is enabled.
> 
> Qemu is identified by its marchid. Older Qemu reports all-zero
> mvendorid/marchid/mimpid, while newer Qemu reports the marchid 0x2a (42)
> allocated to it in the RISC-V ISA manual [1]. Register the events for
> both ids so they are available across Qemu versions.
> 
> [1] https://github.com/riscv/riscv-isa-manual/blob/main/marchid.md
> 
> Signed-off-by: Atish Patra <atishp@rivosinc.com>
> Reviewed-by: Charlie Jenkins <thecharlesjenkins@gmail.com>
> Tested-by: Charlie Jenkins <thecharlesjenkins@gmail.com>

Thanks, queued for v7.5.


- Paul
