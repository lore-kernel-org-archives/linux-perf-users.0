Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396334;
	b=oBtnnw5HHExO0vrpsSqPpEGMJuyzKhPxX+gxEi1Ro5o7Jy5HbXCvTDVhf4k06X1CsMU/
	 7c72J3zA+CDKiw1ijTpJGJMMK2g9ilLqv/C8rKT/KPWwSKwArZSD58A9L6eyE5JQbjq+C
	 KQjaHdKRgF0hUqVlv7plO09f9ydpMSx8cjMr9/8udqO/L5r36effqVzsGpHleK9gBz37x
	 x7ToiX9cN7YQLG56t6h4HOITB4DPwYvbgPH2qkDzEzfUaEWm4rwygH6JYSENFiYVVE3vu
	 jBhvh4Ez4K43FycHagjKHpRwW9uXCIUcKBpXGyu+am6G57LqG7bj6u+wY2VDGI++69w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396334;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=54ZBv7uEQR0srRlSJR1h4xTM1sbCA5gI9TX38i+RYyk=;
	b=SOfDc8gIuMjFHrIK4bmizD13yF24VedECB55/NVxAEifH9Z8y3lHl63l1kLD0K1nEiOY
	 4xKGgvLX8w1nfqTFZe4yljg/b2VtPgChq63b9Fp9T6cA3M4rvrewAzm45WHmXyLjf/Kw9
	 lhoDcMXUxeEH1PWvvQgkQsitD4IvNbcV+qQZvGhfSMYAA3zClqgyeiQ4MVZxKsHXLtcru
	 iDv6SjkFsjJEPRSihyCHyHq2/QAabY+NQkYrHNT/QR8fbnqO6nm80Hv8iBCAVa9TYlI1q
	 KZ5fNTmO7dSBM0V4E21dbuLF0anFZ+lc2NOgPOz8zIgiT/3rHBllHDeopaxRJgGETzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rml6iny2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8D9A606A31D
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 04:45:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rml6iny2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 903401F00936;
	Wed, 16 Dec 2026 04:45:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797396334;
	bh=54ZBv7uEQR0srRlSJR1h4xTM1sbCA5gI9TX38i+RYyk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Rml6iny2YrGDErsNuR9d4D8Yxza4zUGyuKjV0rmsjB3mLDvQQa/UxPyITzlw78i3c
	 0QBMY+EIqXm+7QbbsyD1nzACsU6SNZgFYY8yFxZTa3sryR6LJ0Y5mp/NTyhVmenJqQ
	 rEWUCVAa7quLHAPgwijxqp6URrPTGzEWUWzKD2T3b6RcJt5QCFDjgxaBUudR1Ha2q7
	 mqpBlQL7LJpjqdYzlZ5Q3aPOP6osMorcwk722av6f2Y1ED8l1F8ATX4x8Yc+S/sxl4
	 T9U7F0vSA/1Vrg2xjz1YSIm2exkZvIcq68kHLQrw/RLoytqd/bZQ4S4if66fo9hJzG
	 KLbbncVu82yyg==
Message-ID: <sashiko-outbox-272096@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v26 2/3] perf record: Avoid looping on a weak group that
 was reset
Reply-To: sashiko-reviews@lists.linux.dev
To: "TAKANO Mitsuhiro" <takano32@gmail.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261216042858.1914294-3-takano32@gmail.com>
References: <20261215202753.1520091-1-takano32@gmail.com>
 <20261216042858.1914294-1-takano32@gmail.com>
 <20261216042858.1914294-3-takano32@gmail.com>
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
Date: Wed, 16 Dec 2026 04:45:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf record: stale leader nr_members corrupts
  HEADER_GROUP_DESC
--

commit 93d71b40a37ed046c21f11e7206eccdddd937230
Author: TAKANO Mitsuhiro <takano32@gmail.com>

perf record: Avoid looping on a weak group that was reset

This commit prevents record__open() from retrying weak groups that were
already reset and updates evlist__reset_weak_group() to return the first
remaining member when the group leader has been unlinked from the evlist.

> diff --git a/tools/perf/builtin-record.c b/tools/perf/builtin-record.c
> index 085d3648a30a3..d12cd368a9a5f 100644
> --- a/tools/perf/builtin-record.c
> +++ b/tools/perf/builtin-record.c
> @@ -1384,7 +1384,7 @@ static int record__open(struct record *rec)
>  			}
>  			if ((errno =3D=3D EINVAL || errno =3D=3D EBADF) &&
>  			    pos->core.leader !=3D &pos->core &&
> -			    pos->weak_group) {
> +			    pos->weak_group && !pos->reset_group) {
>  			        pos =3D evlist__reset_weak_group(evlist, pos, true);
>  				goto try_again;
>  			}

[Severity: Medium]
Can breaking out of the retry loop here leave leader->core.nr_members
stale when the failed member is skipped and removed?

When a weak group holds an arch_evsel__must_be_in_group() event (such as
{slots,topdown-retiring}:W on x86), evsel__remove_from_group() leaves it
attached to the leader without decrementing leader->core.nr_members.

With !pos->reset_group, a second evsel__open() failure falls through to
pos->skippable and evlist__remove(), which unlinks the member without
updating leader->core.nr_members.

write_group_desc() then records the inflated nr_members in
HEADER_GROUP_DESC, causing process_group_desc() on perf report or perf
script to fail with "invalid group desc" or mis-attach unrelated
following events to the leader's group.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216042858.1914=
294-1-takano32@gmail.com?part=3D2
