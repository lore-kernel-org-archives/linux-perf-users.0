Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390542;
	b=vMcBvBtqlj885ptOmCHIZow867ys1zRRUKCue8rBzjOOmWEIBBQbX0OpEFGoH5uZA3tN
	 STguN3pODx8GbsKdWVfN9DanHt+zBxh5KZO8QT69iOkPy2sCnRzGEbGx0eLnjnwTgkSkQ
	 KbAcGgHNQC6+lZY+e5SvE/QvfG7b1uGVF8X7UrGwTt0VbpA+FJW+hamwgw/p0WSszcJmd
	 EIQff2A7pKVRu+1guFsF+KtwT9O55gJ15F4DnL4Qo/pB9eLJgbHeLRTpvrZLJrX+4Tj2l
	 brNfmnpyJE+QNjXoqR31tQRLSC5+wl6z1oE7A4KZ79Uww9qCZy2mGV5VvjPAjXoKHBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390542;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=yCt5gGu909mimcxZ+WUrikT0HhBC5hgCQSdp3Go7Ock=;
	b=Jh0VktxQj+Vis5JO64soNJvfl4Gc9swC4KI6vhqjbvZ2+9THeZkhD11ViOW7pjIZvsgK
	 wIfMGorSJtJwUX2k/L40BFaGuUUkzV16knX7ZDpgXyZ3lPYfeL4dlekTYM6xD+Wlnw84+
	 V1tIceUBEG4C7OUgYyK2jfaulLSht21GPkMtUULwGB81xSNzpizfkeexXYjh/9/7bqtHB
	 Q1kw7w/F8U1OAdIdtryzuRf+o/1d9FhqsBNWOm22bCpddGMRLY+0Va+C0G9ICEmmBwKEB
	 qW+Gpo7L781bSUspg2SrQ0+p7A0/ZejanRuN9du36SNsR81PEZQYV1y3otXKBH9sBeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k4mzJ3nt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9592B606A322
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 13:22:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k4mzJ3nt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D576B1F00A0C;
	Fri,  4 Dec 2026 13:22:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796390541;
	bh=yCt5gGu909mimcxZ+WUrikT0HhBC5hgCQSdp3Go7Ock=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k4mzJ3nt0bzPPz3nHM3Mq6fF+jfXdKEhRlmOWml+xDwPHpQgtrjtPsCTJvPOSo4dD
	 4F5reJTMOrDr05AdebZxWeRaXluW7Kp4EmEKO+85l6f392L3yEDmgXg+9azJ0WJ5Qa
	 sBHP+9y+TLvPd6mbwrP5BI53lD9vTEwnrvEyXyHLf7Jzi57w8OGkxNYc9r+di+9zoo
	 abYIgFAAaLzyvaBv03ZAKLYrXofj8t+WlBr4D7H5BLswqAux4xFvAsW9LlMsrRZo9w
	 x43SjOJdh8CT1ygsDf+hYUkxT452Fj6LEv0H8lT0gh4UOJWY7YQ63UQuHi4Fiopzjq
	 YLsv+hYoGBmNA==
Message-ID: <sashiko-outbox-249858@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/7] perf: Support thread maps larger than one record
Reply-To: sashiko-reviews@lists.linux.dev
To: "Leo Yan" <leo.yan@arm.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261204-perf_fix_large_threads-v2-0-a6c077f3037d@arm.com>
References: <20261204-perf_fix_large_threads-v2-0-a6c077f3037d@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 13:22:21 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 7-patch series:

- Patches 1-3 and 7: no issues found.
- Patch 4 ("perf synthetic-events: Split oversized thread maps i..."): 1
  potential issue (1 Low)
- Patch 5 ("perf: Assemble split thread maps in script and stat..."): 1
  potential issue (1 Medium)
- Patch 6 ("perf test: Cover multi-record thread map synthesis"): 2
  potential issues (2 Low)

Detailed reviews have been sent as separate replies to patches 4-6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-perf_fix_l=
arge_threads-v2-0-a6c077f3037d@arm.com
