Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797309139;
	b=ChR24R8uIJdRKpbRlPfnMO29v761b8kGsTdJMzkYzLDFEoNkhxrDvIrU+cMsE5fUDXXE
	 hr15tvh4bFfH1heT29rgN3gmPRJEOf3GYWf+4HiKd+BEomcyjJbYbnNsm7mXVaUsebFEM
	 XifNVXhM4ycAshne7APXQb8a3No7YfOlYB5tGJ27vbIve8/KlL6HjjRAoufIENNBQle9n
	 BH84TD/dFNhkDnJQ/wVK18mwPg/rrTRVYm955XPA58OYe8rduVZ/InKUlzO00JZW5Ay1/
	 21QVE+BjMNmqDcXwfzXBS58Iop9jYsYEJTpSLe2qLuyQUv0PyeS9ybyXuLZxEAedT7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797309139;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iGh25VWnpwW7azrTdLZQzb7FhLXNXOLmB8wFgiHNIto=;
	b=ewNvvSxJICYT4s5ef2QwUGjjRxmtUrjmdKRV8eaMubhWTULN4xkVceY+GFkB95ruOjJZ
	 MNdMyca0boboQdbnkB/DQ+uMrPywcKG/hW67qqFB0+UODqMd3YE6gq7lB0l/TAZLtBMN2
	 UC6msYG4g5LuoUrxXC93tkodKu6xB6cVSiBW8BkewWjOrKuCXz8rj56bdNKKFPGdhDdju
	 bhxdyHkS9KxYLfWq9/r7Tfb2U8U9yGqlw1OEGohwaXeTZJ/8Fj2CwsaL8xazNVn0bo47M
	 qqt53A+2hms1QCbmsuB6tLhLSKnx83+OENFplZTxCD44V+d9K7VqEVKl+lMVcvw4S5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HceH5nfZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34D03606A31D;
	Tue, 15 Dec 2026 04:32:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HceH5nfZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A55631F00936;
	Tue, 15 Dec 2026 04:32:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797309138;
	bh=iGh25VWnpwW7azrTdLZQzb7FhLXNXOLmB8wFgiHNIto=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HceH5nfZqBtB5yaMuoYadTVgl+Zjh4na9tQqYkIxgFH6OwciaIWYgE5q7X1pNqIj7
	 8XfjwmSJxqioJlzW8rWQ5src3yOkDx0yYqbMFb1vBjLp8l+y8FplvDvzBDhewf3H13
	 jp5EsXOdF9uu2YuFNPDOkpwX0C+WS5IiKtIiBPwI9lHAZ68jUN8Y6p2ajTtOCxvlEM
	 Ccb1+hfbZW45GpxR7WoMZrd6ufY8z69+PawZ+SWkp8MYqMWoFkX3Ukad8BNfzXSqdB
	 jk9ekqlH4QRh4wkDfBQ/NVobGPZtUIHg2BtvHWI2RUcenTUWd4xLL7aSbvbrxAJ4M8
	 Q5f/z2oW+JXNQ==
Message-ID: <sashiko-outbox-269982@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf/core: drop oversized PERF_SAMPLE_RAW records
Reply-To: sashiko-reviews@lists.linux.dev
To: "Uphold Justice" <justiceupholdyqm@gmail.com>, linux-perf-users@vger.kernel.org
Cc: bpf@vger.kernel.org
In-Reply-To: <CA+TLk-7HHEkMC1cb05PdU0cz+qaxKWZhk4WoNCgeCBFhHeiCzw@mail.gmail.com>
References: <CA+TLk-7HHEkMC1cb05PdU0cz+qaxKWZhk4WoNCgeCBFhHeiCzw@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 04:32:18 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] perf/core: uninit/dangling data->raw deref in
  perf_sample_clear_raw_data()
- [High] bpf: bpf_event_output() and callers bypass new
  PERF_MAX_TRACE_SIZE check
- [High] perf/core: perf_sample_check_size() runs too early in
  perf_prepare_sample()
- [High] bpf: PERF_MAX_TRACE_SIZE cap in bpf_perf_event_output() breaks
  >8 KiB UAPI
- [Medium] perf/core: perf_sample_check_size() silently drops raw data
  without failing
--

commit d7ad9902c0cc1f6f918733f1b7e73a2d9847b8bf
Author: Uphold Justice <justiceupholdyqm@gmail.com>

perf/core: drop oversized PERF_SAMPLE_RAW records

This commit caps the raw payload size in bpf_perf_event_output() at
PERF_MAX_TRACE_SIZE and drops oversized PERF_SAMPLE_RAW records in
perf_prepare_sample() so perf_event_header.size does not overflow 16 bits.

> diff --git a/include/linux/perf_event.h b/include/linux/perf_event.h
> index e1e11500df097..79f79ba348dcc 100644
> --- a/include/linux/perf_event.h
> +++ b/include/linux/perf_event.h
> @@ -1418,6 +1418,20 @@ static inline void perf_sample_save_raw_data(struc=
t perf_sample_data *data,
>  	data->sample_flags |=3D PERF_SAMPLE_RAW;
>  }
> =20
> +static inline void perf_sample_clear_raw_data(struct perf_sample_data *d=
ata)
> +{
> +	struct perf_raw_record *raw =3D data->raw;
> +	u64 size;
> +
> +	if (!raw)
> +		return;
> +
> +	size =3D round_up((u64)raw->size + sizeof(u32), sizeof(u64));
> +	data->dyn_size -=3D size;
> +	data->dyn_size +=3D sizeof(u64); /* empty raw record */
> +	data->raw =3D NULL;
> +}
> +
>  static inline bool has_branch_stack(struct perf_event *event)

[Severity: High]
Can perf_sample_clear_raw_data() dereference an uninitialized or stale
data->raw when PERF_SAMPLE_RAW is not set?

perf_sample_data_init() leaves data->raw untouched, so events without
PERF_SAMPLE_RAW leave stack garbage (or a dangling stack pointer in reused
per-CPU slots like bpf_trace_sds) in data->raw.

If perf_sample_data_size() exceeds U16_MAX -- for example on the second
perf_prepare_sample() pass after bpf_overflow_handler() for an event with
PERF_SAMPLE_STACK_USER | PERF_SAMPLE_REGS_INTR -- perf_sample_clear_raw_dat=
a()
dereferences raw->size and corrupts data->dyn_size, risking a kernel oops.

Returning early when !(data->sample_flags & PERF_SAMPLE_RAW) would avoid
touching data->raw when no raw record is present.

> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index 614f9f0e65005..3fe2b2e88f530 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -8792,6 +8792,20 @@ u64 perf_update_xregs_size(struct perf_event *even=
t, bool intr)
>  	return size;
>  }
> =20
> +static __always_inline void
> +perf_sample_check_size(struct perf_event *event, struct perf_sample_data=
 *data)
> +{
> +	if (unlikely(perf_sample_data_size(data, event) > U16_MAX)) {
> +		perf_sample_clear_raw_data(data);
> +		/*
> +		 * If this still overflows, some other sample type has
> +		 * exceeded the remaining space; the stack and AUX limits
> +		 * should have prevented that.
> +		 */
> +		WARN_ON_ONCE(perf_sample_data_size(data, event) > U16_MAX);
> +	}
> +}
> +
>  void perf_prepare_sample(struct perf_sample_data *data,

[Severity: Medium]
Should oversized samples be rejected in __perf_event_output() instead of
silently replacing data->raw with an empty record?

Clearing data->raw makes perf_output_sample() write a synthetic 4-byte zero
raw payload while __perf_event_output() still returns 0 without incrementing
lost_samples.

If the sample still exceeds U16_MAX after clearing data->raw, this only
warns and lets perf_prepare_header() truncate header->size, still corrupting
ring-buffer framing.  Returning -E2BIG in __perf_event_output() before
output_begin() when perf_sample_data_size(data, event) > U16_MAX avoids bot=
h.

[ ... ]

> @@ -8834,6 +8849,13 @@ void perf_prepare_sample(struct perf_sample_data *=
data,
>  		data->sample_flags |=3D PERF_SAMPLE_RAW;
>  	}
> =20
> +	/*
> +	 * A raw record saved by the PMU (or BPF) can be large enough to
> +	 * overflow the 16-bit header::size.  Drop it before the stack and
> +	 * AUX sizes are computed from the header size.
> +	 */
> +	perf_sample_check_size(event, data);
> +
>  	if (filtered_sample_type & PERF_SAMPLE_BRANCH_STACK) {

[Severity: High]
Is perf_sample_check_size() called too early in perf_prepare_sample() to
prevent 16-bit header->size overflow?

PERF_SAMPLE_BRANCH_STACK, PERF_SAMPLE_REGS_USER, PERF_SAMPLE_STACK_USER,
PERF_SAMPLE_REGS_INTR, and PERF_SAMPLE_AUX all add to data->dyn_size after
this point.  A raw-bearing sample that fits under U16_MAX here can be pushed
past 65535 bytes by those later fields.

perf_prepare_header() then still truncates header->size while
perf_output_sample() writes the full payload, corrupting ring-buffer
framing.  The u16 header_size math in PERF_SAMPLE_STACK_USER and
PERF_SAMPLE_AUX can also wrap (e.g. 65528 + sizeof(u64) -> 0), defeating
their size clamping.

> diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
> index 2031c37273203..40e7bc0a447fa 100644
> --- a/kernel/trace/bpf_trace.c
> +++ b/kernel/trace/bpf_trace.c
> @@ -698,6 +698,9 @@ BPF_CALL_5(bpf_perf_event_output, struct pt_regs *, r=
egs, struct bpf_map *, map,
>  	struct perf_sample_data *sd;
>  	int nest_level, err;
> =20
> +	if (unlikely(size > PERF_MAX_TRACE_SIZE))
> +		return -E2BIG;
> +
>  	preempt_disable();
>  	sds =3D this_cpu_ptr(&bpf_trace_sds);
>  	nest_level =3D this_cpu_inc_return(bpf_trace_nest_level);

[Severity: High]
Won't capping bpf_perf_event_output() at PERF_MAX_TRACE_SIZE (8192 bytes)
break existing BPF programs that emit larger perf samples?

PERF_MAX_TRACE_SIZE is the size of ftrace's per-CPU perf_trace_buf scratch
buffer, which bpf_perf_event_output() does not use.

Existing callers rely on larger payloads -- the in-tree selftest in
tools/testing/selftests/bpf/progs/profiler.inc.h passes up to 18960 bytes
(MAX_FILEMOD_PAYLOAD_LEN), and commit a60dd35d2e39 ("bpf: change
bpf_perf_event_output arg5 type to ARG_CONST_SIZE_OR_ZERO") notes programs
passing up to 0x7fff bytes -- which will now fail with -E2BIG.

[Severity: High]
What about bpf_event_output() and its callers, which bypass
bpf_perf_event_output()?

Although the commit message states that in-tree raw payloads only get
arbitrarily large through bpf_perf_event_output(), bpf_event_output() calls
__bpf_perf_event_output() directly with unchecked meta_size and ctx_size for
bpf_event_output_data(), bpf_skb_event_output(), bpf_xdp_event_output(), and
nfp_bpf_event_output().

Those paths still omit -E2BIG enforcement and can pass raw payloads just
under U16_MAX that overflow header->size once later sample fields are added.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/CA+TLk-7HHEkMC1cb05=
PdU0cz+qaxKWZhk4WoNCgeCBFhHeiCzw@mail.gmail.com?part=3D1
