Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796966640;
	b=TJsIQ+zPtUFDiNo0KAb1cHzUgN1EacKxvwvO6Hh5OgsOPt02fxWuACSCB4SPWZpCt0QP
	 eYbHM/SGQ8UVfU5/mJdsklvxuz2otg42HIWdGdnMSNCk71t+4j0QW3ikCTO2xOEmIcjQl
	 NskqkpwQaoZE0IUmEG/ZSIyqHouGBeZ8Hbt5FRdDzDpgc5sYqmUwb8ewbI3mlncHvaI5u
	 jkt8W3mJloJ6W6JMgXP926Fd0zGpxaQmU6NNtY/0yFvbpMkhiS3SplzzEa8mMSTUjUrVP
	 koSs4birZM1M0BdqeSX5cp2q9cEOonVpeWhC2Q+t4uhvwcJne8WHrVFYeTtIqtv4bUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796966640;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WjMqW5dJPJaExDdkOb4g8DH2KVUyo5tGa4FcIs7pPMw=;
	b=PU+sVaoT5QZmOZlOfojrNur0iMwFetemQ83W9LDLarM/+WJm8pue1R20mqE/+WPB/YSM
	 vgzsgQNIRYYomJUCSToGbQB8sLg23lU0ocqz/MmBWeOHt+pi/p4pQumpwLshkRXKJASXB
	 3L/gezxhjX3DqCThVJPb6lJPHFvFasBtlUHFb1ejQKHlhiLYoIQ/vi7Za3r80N8cJWLOq
	 PMfqvwVrwWAlSXfxhu++vTN60geBshaeiMRhdvlUY0zDDVY/WKoVtqBWIV8TKfW8lRwpf
	 3hmAfK75M3HcDOEp/ICtIknQKnmtvM/BAQaUA7Fz/92M13Leoyl7+7AYMq79ZzUVSaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EAq4HIP7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03705606A31A
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 05:23:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EAq4HIP7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 735151F0093B;
	Fri, 11 Dec 2026 05:23:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796966639;
	bh=WjMqW5dJPJaExDdkOb4g8DH2KVUyo5tGa4FcIs7pPMw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EAq4HIP7/uTvc9fEEESh79F5XQWS18SpZvl40vbcZuffAGsnasEhKgdmnh/l9BKp+
	 mFJDUuWiOReAFLU7RKbXSSBciZwIC1HvSFMNoJWOcDyDbe2SA3J3j6CBRnVsXGiDna
	 wKTzWdznYUp0rv8SqNcS9BB+6t0ef4ffzMAXiWSRgCUtugbbXMO+qn/KmdIz0GKuq4
	 IcVtQIJERpLg2+ZC2PHcFGNaM6ao7DMFpx2qhnctm3uqFZZPCH004zIbYsKZWyrqRB
	 0/+x2OHLSsI+tzXPZPjPDzpplVFu8ADTZ7eC9QgHVGKbdmQFnpooX5Cry95869RQCY
	 w9gIkeCVlktuA==
Message-ID: <sashiko-outbox-262600@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 1/2] perf script: Move grab_bb() and
 perf_insn__fprintf_asm() to util/print_insn.c
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andi Kleen" <ak@linux.intel.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261211051350.2708575-1-ak@linux.intel.com>
References: <20261211051350.2708575-1-ak@linux.intel.com>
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
Date: Fri, 11 Dec 2026 05:23:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf: wrapped unsigned subtraction in grab_bb() debug log when
  end < start
--

commit 2fbf6dc276a99442aed1ecb5d2042d05d85105d2
Author: Andi Kleen <ak@kernel.org>

perf script: Move grab_bb() and perf_insn__fprintf_asm() to util/print_insn=
.c

This commit moves MAXBB and grab_bb() from builtin-script.c to
util/print_insn.{h,c}, extracts perf_insn__fprintf_asm() from
any_dump_insn(), and adds an end < start check to grab_bb().

> diff --git a/tools/perf/util/print_insn.c b/tools/perf/util/print_insn.c
> index 4068436f26ea4..fd492dcb689fd 100644
> --- a/tools/perf/util/print_insn.c
> +++ b/tools/perf/util/print_insn.c

[ ... ]

> @@ -70,3 +72,83 @@ size_t sample__fprintf_insn_asm(struct perf_sample *sa=
mple, struct thread *threa

[ ... ]

> +int grab_bb(u8 *buffer, u64 start, u64 end,
> +	    struct machine *machine, struct thread *thread,
> +	    bool *is64bit, u8 *cpumode, bool last)
> +{

[ ... ]

> +	if (end < start || end - start > MAXBB - MAXINSN) {
> +		if (last)
> +			pr_debug("\tbrstack does not reach to final jump (%" PRIx64 "-%" PRIx=
64 ")\n", start, end);
> +		else
> +			pr_debug("\tblock %" PRIx64 "-%" PRIx64 " (%" PRIu64 ") too long to d=
ump\n", start, end, end - start);
> +		return 0;
> +	}

[Severity: Low]
When end < start and last is false, does the else branch still evaluate
and print the wrapped unsigned subtraction end - start?

With debug output enabled on discontinuous or out-of-order branch
records, pr_debug() will log a wrapped u64 length as a "too long to dump"
block instead of reporting an inverted range.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211051350.2708=
575-1-ak@linux.intel.com?part=3D1
