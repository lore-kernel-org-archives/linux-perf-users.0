Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797367350;
	b=dG+ALilp3hZnYx8p/ofHgSp3BwDCRs5e9S/dWhiBypb+VgzrkicdOgPZzd8wTbg01cU5
	 vtR1aBxhNnWb24fszk+8Gousvd26MMIWc0Sm5FZtfW8uE2qVx5mQdK4utuO4Sva6M77Uh
	 f1nDJC+BCU2mDKZO0CpRpNwDyW24EJpaVKE+U6kf1cDBNhSN96PdG3CveIQIsFYfZ9i/E
	 1chFaC87/6HOd0507KoClTEJty4f5mDFHkAJHbv8Ed5AuB0DCqW0XpA8laIIJHLSaZ1FM
	 cmH5cvDsmF5fPwx5lnKS3rHa6S4Rtf5QCWL7qzFgG4RJaRFdAWiajCEosdxFbnEm6EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367350;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EwyCQYupm7iMQM5TnfIK9nlaDp5e+7SBJJsFjp2Ly+Q=;
	b=LOHweypkvBLZ9AlUWCN3mmGgESmHhvm+NEPCaNpfp09eJ5PTwlBdnYt88x2TcBDldY84
	 fZPWUW5a2hcfvSrWncZeZvXZqGNvbKF+pYGxt8lxHMgu3RG3fIWp/4P642ZAYw7wc8cHv
	 nuHSOzoE6yQvHAZtEM3hR2rDKLk4kX/8Ou4izfDpPBR4FJeL+SVoUCJriDlupOgStlgYA
	 qwk6v4Yyh0BDMkfw/ykdvn9s2nOjjZqj/jO/lcvtL9NtYFIEk7fzL5VufSeYTv7nQEdgr
	 LiN2TpVaXOrrAVSD/3PPw9tDI1ZqNjkLTfs3niAHWdemIWzPNpSW+PMZdZoxSaIf+pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fRO5ZLya;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29947606A31D
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 20:42:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fRO5ZLya
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC0A61F00936;
	Tue, 15 Dec 2026 20:42:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797367349;
	bh=EwyCQYupm7iMQM5TnfIK9nlaDp5e+7SBJJsFjp2Ly+Q=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=fRO5ZLya+QnZdfoxkfACJK0oGbVYA+fj6cuIDFl6DH4Alqn1vAxqxaulhK0KvJWhc
	 4HulFULgVJ2mKvGcqPJQOSChsZ+qlNr4cwq1BdLxMDQevPpmz2aqNwzvT5RFDy3itA
	 LUWxGTl8tG/WZSncuy5mLgcpf8PYTq89EdWBl1/M+zq0bfccAnWf4wXFZYMNoRQqA0
	 RF2sNLBIAF3Y3D9oELq5U7cNn1rabkG9ERZvL9NQVhzUOdB/gN9+QVtg5a0QUV91cl
	 4GocucLCH5IZYrlPLLP62H9zMI1gzYUUe27GL+1Hqm3naaIsmDmVCtcBwkYTY/XvI6
	 m+7BKrBQZ7o6Q==
Message-ID: <sashiko-outbox-271444@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v25 2/3] perf record: Avoid looping on a weak group that
 was reset
Reply-To: sashiko-reviews@lists.linux.dev
To: "TAKANO Mitsuhiro" <takano32@gmail.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261215202753.1520091-3-takano32@gmail.com>
References: <20261215160512.1227308-1-takano32@gmail.com>
 <20261215202753.1520091-1-takano32@gmail.com>
 <20261215202753.1520091-3-takano32@gmail.com>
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
Date: Tue, 15 Dec 2026 20:42:29 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] perf record: missing Fixes trailers for weak-group infinite-loop
  bug fixes
- [Low] perf record: commit message misstates which members get
  reset_group set
--

commit 4a12f91d1bd091d5bd767ab0a6dd9f9481d5fb51
Author: TAKANO Mitsuhiro <takano32@gmail.com>

> perf record: Avoid looping on a weak group that was reset
>
> record__open() retries a weak group when a member fails with EINVAL or
> EBADF: it calls evlist__reset_weak_group() and goes back to the start
> of that group.  Two ways through that retry loop are wrong:
>
> - A member that cannot be taken out of the group, because
>   arch_evsel__must_be_in_group() holds it, fails again and is reset
>   again without end.  Require !pos->reset_group, which the reset sets
>   on every member it took out of the group.

[Severity: Low]
Is this description of reset_group accurate?

evlist__reset_weak_group() sets c2->reset_group =3D true for every member
of the group in evsel_list, including members kept in the group by
evsel__remove_from_group().  That unconditional assignment is what lets
the !pos->reset_group check stop the retry loop for held members.

> - evlist__reset_weak_group() returned the group leader.  The CPU map
>   propagation can unlink a leader whose CPU map is empty, as on a
>   hybrid machine under -C, leaving its node self-linked; putting that
>   leader back into evlist__for_each_entry() walks its node forever.
>   Return the first former member of the group instead when the
>   leader's node is empty, so the members before the one that failed
>   are reopened as well.
>
> Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>

[Severity: Low]
Since this fixes two pre-existing infinite loops in weak group handling,
should it include Fixes tags for the introducing commits?

  Fixes: d98079c05b5a ("perf evlist: Keep topdown counters in weak group")
  Fixes: f7e36d02d771 ("libperf: evlist: Fix --cpu argument on hybrid platf=
orm")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215202753.1520=
091-1-takano32@gmail.com?part=3D2
