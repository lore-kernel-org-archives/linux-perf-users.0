Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804647;
	b=tqCahgEnXoTspyuEANf3Kzx6/e9M+lPzdwCAEG2JMHsBE4honduSF2lVh2oyqmO8NdRv
	 inIOki1g9uIGTAH6rTaJNM/nA+UBszpIVAJgWyeqofNCQXX6kaJ3kQ2XEg2V1iAOTwifA
	 G9427bfw+yhdIx1LHf/0qp68dAfZuEFz51nNp6a1+pkX266sIvVzZc8lLBiCa0VLo/Jm3
	 Yh0mFgLIdzBS4wbfiO/K4/R32QUbme9kbV5OMyUYgOIXPaqkoFN+ufYuL2Kdy+vY5kNW1
	 cGhGFXsMZciCebLnsW84pkNsmnhauQfx4Z2qCpBVqUexuBi2yzGTxLkIh4Rc/Pp1BPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804647;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=OxBXTR9l1gj4d6Vdmt+h81jK/XnADvbxZwUyX5pTIjU=;
	b=aOLYUYVdOMpFK3icEvC87ZTnFxotj1rK7SkhVdjlP269dSGxDIi3De1BVhQzNep0FcbT
	 zxnv1/qu2V8c8Wcst6f5iza6t4QHRbUrwZb2vbol4jLn1T+MSGXbnsMsOn2mrWgRPoHDw
	 P1JOkl/2vtPn1gmWMUa3M1VLDpF4fbbKsNUWx1QP+9HMj7Twprl2zOS98DA6VA9mQOBz+
	 0db+qR1Q21FHrD66Awzd2jddZxMK2B67p2kIbpIBcMG5UDwULtIcWeJhrqdRVgicxGstY
	 fLPIS7ExA3AcKgwLeOvY93qkjo+b9iUq6rlpoSOsQpx1kLwEy7Uz53phwIaJ71nT/pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aeD77rZr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19490606A31D;
	Wed,  9 Dec 2026 08:24:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aeD77rZr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A45741F00A04;
	Wed,  9 Dec 2026 08:24:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796804646;
	bh=OxBXTR9l1gj4d6Vdmt+h81jK/XnADvbxZwUyX5pTIjU=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=aeD77rZrVI4lNMLRuchajo/PxzY/M0V9d+gJ/uMdVBczwIA5YBDysGtn+7eD/QSXa
	 TH0cfCYjaxw5M7WAN99m/FttTCZFya4n9lO90nv7I/e3gc8XZfUM9GztTiwQEJ517X
	 LH7RpZ1Kw/4NTxLx50zam9dWZQrpHDIKVc5K/Sue554oXaj/RUaFfeK33PPUfmeh3e
	 dnby6k8Dgwrok5YZft8i+2u6i9N/PolQr7KDfUdL9pG1lA1vZfNyi5m1S6zdPWlzcm
	 yy8RZvFF+XSxMX/bcSV9gchTrFWwmHjq1SIw/QRAg4yTV2+Z6bU+GaNUPIfUB622tv
	 zrSq0ONbL27tA==
Date: Wed, 9 Dec 2026 01:24:04 -0700 (MST)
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
Subject: Re: [PATCH v9 19/20] tools/perf: Support event code for arch standard
 events
In-Reply-To: <20260807-counter_delegation-v9-19-58658104e487@meta.com>
Message-ID: <8cf2b647-b57a-60fd-c0c6-7fcccc3bcc60@kernel.org>
References: <20260807-counter_delegation-v9-0-58658104e487@meta.com> <20260807-counter_delegation-v9-19-58658104e487@meta.com>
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
> RISC-V relies on the event encoding from the json file. That includes
> arch standard events. If event code is present, event is already updated
> with correct encoding. No need to update it again which results in losing
> the event encoding.
> 
> Signed-off-by: Atish Patra <atishp@rivosinc.com>
> Reviewed-by: Ian Rogers <irogers@google.com>

Thanks, queued for v7.5.


- Paul
