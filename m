Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645206;
	b=bSeVhb5TM2j02pWz4UyNtrRT919SXGA9f9VkZHMpI69Ain5Gig8Kd17r/QjPJAHssZlT
	 T/cys6vgPhmJPfkdTaCU7yiE4iHfRvZgzjAmRVme1hLYTnDGYhJtbkrc0Ms5jpywiaphK
	 lAIECfS9kOfa1j0aipp1oIKHj62u6IYOZVyMSWtgzCmX5eecJOvxAb/SK8r693glQZOs1
	 8I7cxVZzaqbQeB5b4vhpwBHf3Sagdpp7Ro/oUwjUUMEekOH33PW61cqRCKbfCJlhRSNEl
	 lrQcqVNrgm8a2Hfrp/FQ5V9BvP59WXbg19Oc4YUGIBOEDsLoL2PsMXPy7b8pJ4xDREA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645206;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=pousb56e6WJnUJ3Am7wd1U8UsKMqOtu0T9I/+EkrBKs=;
	b=jHAQYGw/bh28nwHaFaAl0X3FGwhUV4UduhT2w33yspaKVJkGASdDHLfyzafBgm9+3gf3
	 SU7uAvehvGFZsu3daDksIXZ/WkP4eHqMApzACkekx8GCuSAz7VB9M/9WtprB8lSi83xzE
	 38O1bw7AvPGPZyjuPrNG2UEg1tomevvx9AMft2qD+xs8iQwx0RRxD9xinb0z9OY3MdkeZ
	 CHhOcO/jeDyXjgyokh+j27eMFq8vV4e0YdbzEYE3Rq5cDg+cfuvW4PXlfIPjD0eVVCm1b
	 wPJLoqNPUG2d5C0Dzp2A3Q9tz+Ohuw5XggcL3LF4sweu8MnywZZBcI8zR53sM8njJGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cdJqihTc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F12B606A322
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 12:06:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cdJqihTc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4A801F00A07;
	Mon,  7 Dec 2026 12:06:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796645205;
	bh=pousb56e6WJnUJ3Am7wd1U8UsKMqOtu0T9I/+EkrBKs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cdJqihTcbbE/MSGFnmk5sl+akoIBDI07FveiRkhPeA52obf2Xw+d+aBozb/Pn5PKc
	 6ADI27dRYWxiE2xUjXigZ6rHTgBygoCLU8scbwNCWA05vyXey1shFErT2zUFaJe1TE
	 GCvZllR7PJd7sqjmhhcH1NSPpW6j8c9mrq8t8nPaLmlvRDE3fdPVRcymLoDFcsKq5K
	 pdlFdxWThblCA4qWrchyO/ruKUOx1U8t1i76dNqJsiSvVu9U/z9fK9mlC197ia+50V
	 bMMoDs20/yB1K6pk2KRraeIWMmA9ls6t2d0CjViKyh9BZFLldNBLlIvHlihnch9UKM
	 IplTgGCwKRzCQ==
Message-ID: <sashiko-outbox-253981@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/8] libperf: Check for overflow when allocating
 xyarrays
Reply-To: sashiko-reviews@lists.linux.dev
To: "Leo Yan" <leo.yan@arm.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261207-perf_fix_large_threads-v3-1-7d7f40389d0d@arm.com>
References: <20261207-perf_fix_large_threads-v3-0-7d7f40389d0d@arm.com>
 <20261207-perf_fix_large_threads-v3-1-7d7f40389d0d@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 12:06:45 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] libperf: missing Fixes trailer on xyarray__new() overflow fix
  commit
--

commit 8e7d49bb3f3023cc1dd207d0199dd1ce9711fd16
Author: Leo Yan <leo.yan@arm.com>

> libperf: Check for overflow when allocating xyarrays
>
> Reject negative dimensions and zero-sized entries. Check the row size,
> the full payload size and the addition of the header before allocating.
>
> Use size_t to compute entry counts that exceed INT_MAX.
>
> Signed-off-by: Leo Yan <leo.yan@arm.com>

[Severity: Low]
This fixes pre-existing integer overflow bugs in xyarray__new().  Should
this include Fixes: tags for the introducing commits (or for the move
into libperf, 4b247fa7314c ("libperf: Adopt xyarray class from perf"))?

  Fixes: 69aad6f1ee69 ("perf tools: Introduce event selectors")
  Fixes: b45f65e8fddc ("perf tools: Introduce xyarray__reset function")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-perf_fix_l=
arge_threads-v3-0-7d7f40389d0d@arm.com?part=3D1
