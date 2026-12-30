Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643588;
	b=2DfuDf+rPgrVP2zvDJcHTwT2liTIECN4td8c93apgvlVOdCfXjHcTsDUOEt9HYGclKYF
	 56EfT0lA+4Z651LPf5u6R5sGckuS4cvu2JnsEW9t+J/frTNT9dKaIocggZyHbwkKzmQdr
	 fM+5IdzabTqZKWlwzPJ5NyJTrcAvG0uVkHUreno5x4XPzzWrADGPcmpfy2Se66zpHYd9s
	 tUsbEzBfblRO1rah4eZD3ridIDbKLOvn29oMIGWjSH2kbNLdn5LngjMV5UaA8CNW78D7l
	 fWrZPVRtjfsq6tsIliWoWRjqSkMcOO8hqgPMvTWGVQ/CmlkUlCUktxB6+Ol0ouT686w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643588;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=UkPxrRAWfHmS/drypIE19a1igjT0AdN6z/nFnimdXI0=;
	b=cjMnSkCpDnfBkA2yuCzof1IKEJLOpm3W6NJM+UHWYMCCU1QUoKkd99l6TvmsnpW9E9hm
	 +iMFbzRbfJKW+ZouLT6pfWXghYTD8tCzCd5DogwZnlCNbZXIsVdVXIIYnKFSYd4S9oOKN
	 OpbgLtzzVh/5I4p69mWg3e3gmYkTpwt4ha/f38OxSZ3UGd/t/eLT3e/Q5DqCTptnHrzN7
	 arjymNb+Ho8zUXPEF4L0I3l/94sOSx+P51l03RDW0EQCbWVa1EyGUtumvYCtyrN+ouMKU
	 4P0he9mz00Xa4ae4w+llh87pwNKbQ5oA9tU12MeXt0gdntUOu9QcrBErmgsj1jWpe5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IUZTGTOd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E18BA606A31F;
	Wed, 30 Dec 2026 15:13:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IUZTGTOd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DFD61F000DB;
	Wed, 30 Dec 2026 15:13:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798643587;
	bh=UkPxrRAWfHmS/drypIE19a1igjT0AdN6z/nFnimdXI0=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=IUZTGTOd8otNdXnM3svtIFm8+mulOy/DdEYCh1edwAQElxY7D34uB0lSJztTb+Tpj
	 WQkTmZ+p6mRv4I+zNzwIOsHPGrvgEAtaOtQHav4A1DVgQuB7/iYNIHpiQv5deFBR/B
	 FpwySlhtuEHLRnuJDQtzwLtW+rayXZjssfeM9dlZyr5KVf51zDn/o2ln4EHpZPQ59m
	 0qDGC1zjbcce6ywC+ChZe9uEKCgBhFFhbEUX/6ZlPJhKe8UkbjygF/pg1Y/zGUTNEl
	 bcycIxEfo5B3prKCpKW4hVT1yb+J478Cv9my2oWulzV1BBeiD1JX161a2451F5NSO3
	 q6Wj0iVs4hWVA==
Content-Type: multipart/mixed; boundary="===============0046631564760971675=="
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <af008378fa066c7fa293a53695bb5740176d18d85c402a873c2836a202a0cb3a@mail.kernel.org>
In-Reply-To: <20261230141802.549628-1-pmenzel@molgen.mpg.de>
References: <20261230141802.549628-1-pmenzel@molgen.mpg.de>
Subject: Re: [PATCH 4/4] perf: Build SIMD register output only if a PMU driver supports it
From: bot+bpf-ci@kernel.org
To: pmenzel@molgen.mpg.de,peterz@infradead.org,mingo@redhat.com,dapeng1.mi@linux.intel.com,tglx@kernel.org,bp@alien8.de,dave.hansen@linux.intel.com,x86@kernel.org,hpa@zytor.com,acme@kernel.org,namhyung@kernel.org,mark.rutland@arm.com,alexander.shishkin@linux.intel.com,jolsa@kernel.org,irogers@google.com,adrian.hunter@intel.com,james.clark@linaro.org
Cc: pmenzel@molgen.mpg.de,linux-kernel@vger.kernel.org,linux-perf-users@vger.kernel.org,bpf@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed, 30 Dec 2026 15:13:05 +0000 (UTC)

--===============0046631564760971675==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> perf: Build SIMD register output only if a PMU driver supports it

TL;DR: Not a bug, but the weak perf_simd_reg_value() default in
kernel/events/core.c may now be unneeded; dropping it or guarding both
definitions could turn a silent all-zero SIMD register output into a link
error.

> diff --git a/kernel/events/core.c b/kernel/events/core.c
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c

[ ... ]

> @@ -8606,7 +8606,8 @@ void perf_output_sample(struct perf_output_handle *handle,
>  			perf_output_sample_regs(handle,
>  						data->regs_user.regs,
>  						mask);
> -			if (abi & PERF_SAMPLE_REGS_ABI_SIMD) {
> +			if (IS_ENABLED(CONFIG_HAVE_PERF_SIMD_REGS) &&
> +			    (abi & PERF_SAMPLE_REGS_ABI_SIMD)) {
>  				perf_output_sample_simd_regs(handle, event,
>  							     data->regs_user.regs,
>  							     attr->sample_simd_vec_reg_user,

This isn't a bug, but is the weak perf_simd_reg_value() default in
kernel/events/core.c still needed after this change?

Its only caller is perf_output_sample_simd_regs(), which is now reached
only under IS_ENABLED(CONFIG_HAVE_PERF_SIMD_REGS).  Only x86 with
CPU_SUP_INTEL selects that option, and there the strong definition in
arch/x86/kernel/perf_regs.c always replaces the weak one:

u64 __weak perf_simd_reg_value(struct pt_regs *regs, int idx,
			       u16 qwords_idx, bool pred)
{
	return 0;
}

With HAVE_PERF_SIMD_REGS=n nothing references the symbol, yet the x86
perf_simd_reg_value() is still built and linked for x86 kernels without
CPU_SUP_INTEL, which is the i386 configuration the commit message measures.

perf_simd_reg_validate() has to stay since perf_copy_attr() still calls it,
but perf_simd_reg_value() has no such role.  Could both definitions be put
under CONFIG_HAVE_PERF_SIMD_REGS, or the weak default dropped, so that an
architecture selecting the option without providing the function fails at
link time instead of silently emitting zeros for every SIMD register?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/52775204389
--===============0046631564760971675==--
