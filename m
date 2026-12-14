Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262460;
	b=M9oC/n/9gdVn2qdFplhP3oddIGEg5cEbpOxPrMeCKST29F1O3gZtPC7eAOlG0LwODkHX
	 E7CTxjbiVRMxnYP85mo7Im3ZnE19Fq6u2NeJSTvjvVSlpMw8pxjofmJVAAI3xtzOMctYa
	 IYsT73Emh74jG09eTW1vsL763aPaKeCRpUOJUAAQmQhr8Jd2wdwDQE1PLHPYVx12v6W3t
	 H5D82mCGn7gW/CI8FYfUQRwcmDmTVq5H/44ZlXg0GG2SBSK7eHdwyE2uE775URw5mCeI5
	 4Rb548Nh6epCZva5ghGOrbI0vGdqYYQMTlid4I8ULhfx7zZsQL78TUIPNnLmmiJq4wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262460;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=riIDPGlc7c/Uogh2nGrPq0LUTgooCXU8JJPCbvZoMhs=;
	b=daJpW/Jr1eti522pEDaiaTK2C06LClDxC66V7WfAYfvW2/Wue0Inz6k+NU+P5s/DfhJE
	 3+rUg0CcmpfZt3vfjRZT7GeD9f1b9TyLWmRT1VG2jyZx8AReHQDm8dEgCzo/LwfE/tPKK
	 mbGwi7NZ+8O+ZMQTwATU/PHpetznS6AHKDl6gc7w3JIHuVA74Qfro71JndnEsDUJOs3oF
	 5/TajZ5Gzhs/rA4HMvmXAdVR/ctv6HR/WquvFrL7UR5Q5ckTQy0w3l9SCjnh+Le5dHKHy
	 QnFAwAMc3k6uuoPKX/ks0uiK3LzXCVkE13iC6s4PZelnesRz2F1hIDANa9W8SAkMtSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aZjtaeBy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA49A606A32F
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:34:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aZjtaeBy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A6B01F01564;
	Mon, 14 Dec 2026 15:34:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797262460;
	bh=riIDPGlc7c/Uogh2nGrPq0LUTgooCXU8JJPCbvZoMhs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aZjtaeBy5/qXbSzE9ZRWbkRuSsos1FdVqrdHjX3lqrVUh0UjHLF3tlpCjX22rBtRX
	 mS56u8FYVOgnrB0w9wiC5DXCDoEGfU3bsVNg8efOPe5LDQAl7vhhZX2f7PEAa2WlTz
	 g5AYu+5M0ha5w3yDZpNZn9dd634H4ZnphioQmd4WkdH+EI0GjeoIriZ+DFXWq627mK
	 OWMnIUZCOw0LBcaJxPoK2999uQqJInqjDPb1SMZgQoNwxyS4D1jAey2xRre/RjtzI4
	 MX4x52ijlPTbs1PZ9JYkSFYHCyPKYYO7b7Z5waYH9JQwtA3NXtVNymlORjPJz5GPBB
	 YzsoRPlewBycA==
Message-ID: <sashiko-outbox-268886@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 33/36] perf test cs-etm: Test trace is ordered with
 context switch records
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214-james-coresight-jit-v3-33-ded477841da5@linaro.org>
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-33-ded477841da5@linaro.org>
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
Date: Mon, 14 Dec 2026 15:34:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf test cs-etm: context_switch_thread.sh fails when HW lacks
  timestamps
--

commit 7adc88cc1a3b432b9d554c18a16e916fa1b1a522
Author: James Clark <james.clark@linaro.org>

perf test cs-etm: Test trace is ordered with context switch records

This commit enables CoreSight timestamps in the context switch attribution
test and verifies that decoded branch samples appear in timestamp order
alongside context switch events.

> diff --git a/tools/perf/tests/shell/coresight/context_switch_thread.sh b/=
tools/perf/tests/shell/coresight/context_switch_thread.sh
> index 2b9c44b86c591..59ea1ed1c315f 100755
> --- a/tools/perf/tests/shell/coresight/context_switch_thread.sh
> +++ b/tools/perf/tests/shell/coresight/context_switch_thread.sh
> @@ -55,7 +55,7 @@ mkfifo "$cf" "$af"
>  # Pin to one CPU so the two threads alternate running but record into th=
e same
>  # trace buffer. Start disabled and use the control FIFO to only record t=
he
>  # workload and not startup.
> -perf record -o "$tmpdir/data" -e cs_etm/timestamp=3D0/u -C 0 -D -1 --con=
trol fifo:"$cf","$af" -- \
> +perf record -o "$tmpdir/data" -e cs_etm//u -C 0 -D -1 --control fifo:"$c=
f","$af" -- \
>  	taskset --cpu-list 0 perf test --record-ctl fifo:"$cf","$af" \
>  	-w context_switch_loop > /dev/null 2>&1

[Severity: Low]
Can enabling timestamps here cause context_switch_thread.sh to fail on
CoreSight hardware that lacks timestamp or counter support?

With -C 0 and no explicit timestamp option, cs_etm_recording_options()
enables periodic timestamps.  On ETMv4/ETE hardware where TRCIDR0.TSSIZE
is 0, cs_etm_validate_timestamp() rejects the event with -EINVAL, and
when TRCIDR5.NUMCNTR is 0, etm4_config_timestamp_event() returns -EINVAL.

Since the script only checks for the cs_etm PMU, runs under bash -e, and
redirects perf record output to /dev/null, perf record failing causes a
silent exit 1 instead of skipping with exit 2 or falling back to
timestamp=3D0 for the attribution checks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-james-core=
sight-jit-v3-0-ded477841da5@linaro.org?part=3D33
