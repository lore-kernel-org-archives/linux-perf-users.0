Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921933;
	b=lzbk9iTAPvM19JIEgDG5ELsTiPcFbIxKcchdHoaat1V/E16cAH4oD+89LB1nJwUWIHBj
	 zGolx8nf8YwrIEmKcGJiVuoEuVmITUBdApc1pGoPBBWoPOzGWZX/5Uh15d3//Tx7vRIoc
	 yeUv2MoDE10aedq0Bc/CiclN3N6hHTptpkgF6iicDbnPj02Nbq6whZJGMJhf1sW7MPxUI
	 8YHZNxx/oueA88Hj5KWJ7VA/ve8b+FH1gZQCSlEplbzYWerT3kLiqHfSAPKrcNU9DaSUX
	 1mAiMaber7eMtGzZ0CtRgIGJd89vM4pDxOns0FeiyvmNCxSw0TsL20+WL+SoWNmBZyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921933;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dGla/CVCPOXb/YP0/C205tG/OQl/T4WKnIxkz12Y74E=;
	b=H/jccbdsM1sL8n7ji2WBjpYlCh9heuInLjKyEcF8sUk3uMjUY0WO+HiB85xJ7663+h3Z
	 Wbou5dqq0AM9Ql+PMvOw/j3k/TIfGypS0emOaMoug5mt8cHD0/47O0B5l38AwvCRNlCA4
	 fop4MBkHnpfKwISCovowDdVKI+D27XEEEeNDpnJpJOIW3pWBOwVj8g5bh2FockBZX5dSr
	 f4SiFHYElTFU46usBBgEmm4O/Jq8G22XI2ZVscuSPj+Y6e+ipMWXqRMphTlZRQWYP2zMt
	 CfJFiXFcj29llHbzeaNT9lXejG2FJtRbMrMp0eQjzVpeOZLYKBbwqy8q17dZYGW4UEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S5IJfxS1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2148606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 16:58:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S5IJfxS1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E22A1F00A06;
	Thu, 10 Dec 2026 16:58:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796921933;
	bh=dGla/CVCPOXb/YP0/C205tG/OQl/T4WKnIxkz12Y74E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S5IJfxS1LvjT5/fswtLkFu6MrNa3E8MzchTsAzWqEwOTFnrzsHVi+h9jpB6ek7z2k
	 LJ3gWyAfuGKAg6tyEo5jYs7JU03Z68/SLdf+/IIgx/nneFv8/0kqTE6heZ3ik+8xl6
	 JuTCO65afoeZ3JgFbC5PhzOdESXlwiieTav3ILARKfI3SR/2ql3GNhi4qHcMf50Dth
	 8knAmkGo2uOh9SWrIi2eFgEgFMZVNFyKM/N3gC3q25ZqC8S5ZR0+Gn+qxDGba98mZL
	 T3ulCOv8INYfBJj2hXSRkSh1NlP6KxnJ4QOOwAkiM2Ki9Mf0bao+Z7AFG4J43lAVya
	 kyn6a+Q2m0dIg==
Message-ID: <sashiko-outbox-261690@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 32/35] perf test cs-etm: Test trace is ordered with
 context switch records
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210-james-coresight-jit-v2-32-981dc795deb0@linaro.org>
References: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
 <20261210-james-coresight-jit-v2-32-981dc795deb0@linaro.org>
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
Date: Thu, 10 Dec 2026 16:58:52 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf test cs-etm: stale 1ms timestamp slack weakens ordering
  test
- [Low] perf test cs-etm: context_switch_thread.sh fails when HW lacks
  timestamps
--

commit ac2b362172459496b59cd5c9e6e7c9ffe7469ec0
Author: James Clark <james.clark@linaro.org>

perf test cs-etm: Test trace is ordered with context switch records

This commit enables timestamps in the CoreSight context switch test and adds
a check that decoded branch samples are output in time order with context
switch events.

> diff --git a/tools/perf/tests/shell/coresight/context_switch_thread.sh b/=
tools/perf/tests/shell/coresight/context_switch_thread.sh
> index 2b9c44b86c591..584661cf47b02 100755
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
Will dropping timestamp=3D0 cause this test to fail silently on ETMv4 hardw=
are
without timestamp support?

With -C 0, omitting timestamp=3D0 causes cs_etm_recording_options() to enab=
le
periodic timestamps (DEFAULT_TS), which cs_etm_validate_timestamp() rejects
with -EINVAL when TRCIDR0.TSSIZE is 0.  Because perf record stderr goes to
/dev/null under bash -e, the test exits 1 instead of skipping with exit 2.

> @@ -65,5 +65,23 @@ check_samples
>  perf script -i "$tmpdir/data" --itrace=3Db -F comm,pid,tid,ip,sym > "$tm=
pdir/script" 2>/dev/null
>  check_samples
> =20
> +# Decoded trace should be output in time order with the context switch r=
ecords.
> +# Allow 1ms for estimated trace timestamps.
> +perf script -i "$tmpdir/data" --itrace=3Db --show-switch-events -F time,=
event > \
> +	"$tmpdir/script" 2>/dev/null
> +if ! awk 'match($0, /[0-9]+\.[0-9]+:/) {
> +		t =3D substr($0, RSTART, RLENGTH - 1) + 0
> +		if (t < last - 0.001) {

[Severity: Medium]
Can this check enforce strict non-decreasing timestamps (t < last) instead =
of
allowing a 1ms backwards slack?

Timestamp estimation was removed by commit "perf cs-etm: Decode one packet =
at
a time and don't estimate timestamps", so the comment above is stale.
cs_etm_decoder__do_hard_timestamp() clamps trace timestamps monotonically a=
nd
cs_etm__pop_heap() merges them with perf events using the same sample time.

Because context_switch_loop only runs 100 iterations by default, a 1ms
tolerance can let out-of-order trace across dozens of context switches pass
silently.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-james-core=
sight-jit-v2-0-981dc795deb0@linaro.org?part=3D32
