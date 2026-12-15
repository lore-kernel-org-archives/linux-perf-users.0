Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339709;
	b=Atp2aQ6IDL/e7vS5cxeWtJVQNbOxG52QINrt9NUhJV4AiY6UNOWbt76WB2u1YKFgx30b
	 /ERgO7ynf7fjth9fooSJ+E+Y1LgFrFVkwI9pgpaDFoJNgnvSecU+MLqhsxfGJxBctMQuR
	 DDy0BJDtrj6ObCN/1KxwA1Y1xMilTkZjB2G98K//3TseLwkx5O/PHFZx0gtFaIY2j+3mF
	 B7YCQqtscZET31ZRsG1kIADoQzPI1HVRvVyZfZMoRZRKJU1MPSIlzq/rqrq3GkitCk8qz
	 LMGmLPDFeKzgBUUIVdXymE+7QrSYnnjtMZ/QgNL+oJBIP4SEkOU90yQN7cDAj61FPGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339709;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lrI8tP89Zk3tuM3qPN/tp/rtg01JMgDE9Hq2n82P9aY=;
	b=NfAlRbUOeVnmOassF8oBzFrDfrDQ+GZQfiyhfub1cORaEMvgTfc6MsjFT8prKiENhXYR
	 aj2/Lj5igUBGsrq0d54DzJsuX2PBP+fk5ZY781dQF41kZEWV5Arm6iSaIy5RTts+htK5U
	 +K0wyN/vsh6Y3zP/A3AL423t79atL5Sx5/0es9/I7Z/8TfDFyhVbwujC5B0t5Sb4EHdF6
	 MMwXA4FR/UYSbT5ZpZ2wMYQdodN3cnNzYyGCvCXADKLxJYwsY3iGYT59pteuNyX+DayS6
	 xNUts4LSJP8cxOu0cJW7nXpygzZqlFUiJiFv5jPAsrfd4fIKK5hzDPfnH4FBzfxnkcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FJ3dnYLs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 468CB606A31D
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 13:01:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FJ3dnYLs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2CCF1F00936;
	Tue, 15 Dec 2026 13:01:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797339709;
	bh=lrI8tP89Zk3tuM3qPN/tp/rtg01JMgDE9Hq2n82P9aY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FJ3dnYLsYeXEyscVMw/uWKeZLfzDd/ffgsdz6t9YKGf4bB0QUR/bFc4VneaGKCXaI
	 h3gpndSAYXVeih3PCbNtEGAPUkyctk0mLRB96k2TeMcnpFhCAwdwZRRbZ4ZOR/rJ5X
	 rv7Mpnm4knKDZ3/+Fw+9CvQ/vO17bkBFZXtpLxHIKCevZ5VTEzN6wztMMjZt7qm7RM
	 dAKJRh/Gb6xicPrurCoAAL0RQAv3YNLkLe1TnXzph5Rus+WEhwZBoFTYCNTc9Lq0mc
	 DzlNeviS9hDOEOBoNpVivx3tNk27MAidXUpH+ZjZAxDNnjfKQAdBRi5V6zhuKGkPgi
	 Hvqizd8AW4FLQ==
Message-ID: <sashiko-outbox-270634@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] perf/x86/intel/pt: Fix output offset for regions
 after a smaller chunk
Reply-To: sashiko-reviews@lists.linux.dev
To: "ZhengYuan Huang" <gality369@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261215125252.3730949-1-gality369@gmail.com>
References: <20261215125252.3730949-1-gality369@gmail.com>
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
Date: Tue, 15 Dec 2026 13:01:48 +0000

> [BUG]
> On a host with fragmented memory, a non-snapshot intel_pt event with a
> 256MB AUX buffer, enabled and disabled a few hundred times a second,
> now and then reports a 16ms window of 270806656 bytes of "new" trace,
> more than the whole buffer. The reported range is zero pages that the
> hardware never wrote; the buffer is then "full" and later starts fail
> with PERF_AUX_FLAG_TRUNCATED until the consumer has moved aux_tail past
> the phantom data. Kprobes on topa_insert_pages() and on the return of
> pt_buffer_reset_offsets() over 36 buffers and 730k starts: all 14
> buffers with a smaller chunk before a larger one had wrong starts, the
> 22 others had none, and 1607 of 1639 TRUNCATED flags came within 2s of on=
e.
>=20
> [CAUSE]
> pt_buffer_reset_offsets() programs the hardware to write at
>=20
> [ ... ]
> packets; fixed, 104 records of 6.5MB (6.8MB perf.data).
>=20
> Fixes: 52ca9ced3f70 ("perf/x86/intel/pt: Add Intel PT PMU driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: ZhengYuan Huang <gality369@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215125252.3730=
949-1-gality369@gmail.com?part=3D1
