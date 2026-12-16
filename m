Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412141;
	b=07l8xilAefpY9MMRqNSeRsqeqpnyjXy4C5lXY2uWXTCwFmN1V2DkwpGSstD9Bo2S1PWg
	 pDucyOk3ZWJ6d/GjaVL9zMzzIhMqM2HyYDs/TqHIO39yjQ11rUhq4BK2qyp2FIqEAYnyt
	 DMITibN5QUz90p+s+T1194WGiUet1m1gRv35WEB+V6plDrH+9LqlUd3ykkr/zykc+B4C1
	 lbi5u1J08IysvccLBhhC0uGeq/baAJj/44UhYwM02oH/HLY14JmwghlCPW59qf3EREu/H
	 YvesX3faGiE8lhZzfBujYuc9gxYiymluUNKLYilBqxsF+anMfvBQxyJXKVcFExboERg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412141;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fgIzcwWElneOxxOSYoFUzo1J5fMdkTWOi7Ri3AiEGJc=;
	b=Yj/tKbl8fb0Wf4NQmiwpf1XeANmh1LALM2Der9CiFy1AIoBkL2yTK+7kIu6epIjLrcLh
	 66ZpVrZnFaJRdDKFcOFT9Vib8HX9mV+aghVV5cUGlOF3Nu5HFWhsFeFbeiE59KUSAFssu
	 /EbTkz8ZF+GDrMbpAAc8lJvUAp77nsDSNECkuoZXf3HGCci9Cy+BmnkZz7raoJZ5RsjBt
	 P9eWy8mqC2Q8PT/kOIYxOvbdpzabrhmA0IPLbgTIWsvs2kDOzFaYzFDTKmiBw5rsM5hnd
	 jHXSvue7IUOi+twZyVM0IAKwob6u6EQ5DuY4xEylzlrS3qv82EDyyMys8h8D9aqDjTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nJfktnEp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C996F606A320
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 09:09:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nJfktnEp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44A721F01562;
	Wed, 16 Dec 2026 09:09:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797412141;
	bh=fgIzcwWElneOxxOSYoFUzo1J5fMdkTWOi7Ri3AiEGJc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nJfktnEpMTjqo9Osiw2zn2D6mPOToeV1lI2O59uerecCEvWK7LrI/1ZcJyK8GWYYQ
	 14dHeW6Wm9n2WeVY7zLmP+PSgXOx1lkgIilRtJFEo+01AqTTijcZC9nHwf/qhHAPO1
	 8Ua+GhXa5jioNmwdw4EhWXkXhmlAfhcXfiuPY4Z3uyOAAb6dCgotSUBz/qJbWvibPB
	 GElPZZXgtYQD99Y8k8lRB9+JYiTFpRZPgJICS4s8cIbcpu6+MFSxU+atRKphDTG2sm
	 vNbIwPH55hMxBM+6o6jK0a1t+0AaSUvYXX+vJth4W9YoCb+q9rl4FN+an8C0e9NZ0u
	 uOYOvde9k1w2A==
Message-ID: <sashiko-outbox-272614@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 00/24] perf symbol: Lazy-loading improvements and
 DSO/symbol shrinking
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261216055313.281856-1-irogers@google.com>
References: <20261216055313.281856-1-irogers@google.com>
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
Date: Wed, 16 Dec 2026 09:09:00 +0000

Sashiko has finished reviewing this 24-patch series:

- Patches 1-10, 12-16, and 20-24: no issues found.
- Patch 11 ("perf config: Add core.lazy-load-symbols config and C..."):
  1 potential issue (1 Low)
- Patch 17 ("perf unwind-libdw: Refcount Dwfl_Module dso userdata..."):
  2 potential issues (1 Medium, 1 Low)
- Patch 18 ("perf dso: Add dso__shrink() and dso__try_evict_defer()"): 3
  potential issues (1 Medium, 2 Low)
- Patch 19 ("perf session: Add dsos, machine, and perf_session sh..."):
  1 potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 11 and
17-19.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216055313.2818=
56-1-irogers@google.com
