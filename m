Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798711472;
	b=3XQ/03Zt36/fnuhX1ZT50GJQ95p6OrU9pOdoPA3bEJl3xTXt9Lna6zgyuXIMFqRHy8eG
	 LPEHNgKMu4sFmdH9F63LJmreabujoehAOQRR8kp9/CEXHF0vToWNPWEOFqgGjU++QB1lv
	 S6YpDpQlgpj95v4WYEmqFPaIoJClKKzvq3zTzgeQUTku88mPsLGBqWjH4kF1neYFyO7/S
	 D9TDldx74m+mbbX+6MfIdfwoQXIePEmSUk56ATq7/BtelbPJXDS4cG3MoTCTmNhi6J5o0
	 MHKtv/5CnWJ7xjSnuqrgtZ+IA99SzGaUwZ11NGX+Xs48g+rAeVDNB0mnbDO/DzdudPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798711472;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TDVwFwc5mBEUfBKTIM8sPrHqRI4kruaA4dY3a2PKmyk=;
	b=Zlo8Le26CiN+49n1lC13efIYL/fpj8HUGUfzr2/PKwYOdTvtxGupGsvIVLQkEyzcpt8+
	 2DNeef7vzs/uB37qV11dENTgkGEFHf0Y3FGuyLXVVwcwWW+B4IA/2vx7daIatse7Luu0f
	 5U0KY28xBlZYOXg733Cgwfa8hOO5xxPHG89YlyT9PbF3Bc7n12ejVIIo/Q0u+reCWJp4z
	 bKtjnsuVgsnQr/VEZ7m6sgiJiUKtxS+gr4gvor2d35W564ZeYlU7dyBcaxia1gA3BkCK3
	 nHGWbReP7Me9beOT+F2BttNSDoarnMjBTkG2TjR1jjqNMlxwAGws55lA/4UOnVzQulg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RAPCA9GN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E3FD606A684
	for <linux-perf-users@vger.kernel.org>; Thu, 31 Dec 2026 10:04:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RAPCA9GN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 287671F000DB;
	Thu, 31 Dec 2026 10:04:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798711472;
	bh=TDVwFwc5mBEUfBKTIM8sPrHqRI4kruaA4dY3a2PKmyk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RAPCA9GNythW7S1p0cSZed7lMXDPfNGyMVn2XdHNT8dRIaWAhnP9WDmRKUDNZAdTZ
	 OgDaZrgRNiopW7VB5GCYArsxtseKPFBng0FXf5OxdTigfoia7txJhbICN6rOX49Fn5
	 gZlXUHCSrYHKaNC2uSZQO+z69TPjjQktumg9YrZoYLy4Pydx8fV+UJKFTjPMJhbihn
	 QQ/suc7GzrZE/cMeryFEueW0kPD+Fq7AoTpVuTCPtzs/2XfwLKayZMYk8OInxa1WvC
	 HBf9S2lMlRsywzfIukntgigz6eWNusTm9FIo3WrJVjE1MmE57aShBNwIGSmGzxjfKq
	 ubjW7yKk0glUA==
Message-ID: <sashiko-outbox-293849@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/7] drivers/perf: riscv: Fix PMU counter restarts
 after overflow and CPU PM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhanpeng Zhang" <zhangzhanpeng.jasper@bytedance.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261231094534.8784-9-zhangzhanpeng.jasper@bytedance.com>
References: <20261231094534.8784-9-zhangzhanpeng.jasper@bytedance.com>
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
Date: Thu, 31 Dec 2026 10:04:31 +0000

Sashiko has finished reviewing this 7-patch series:

- Patches 1 and 7: no issues found.
- Patch 2 ("drivers/perf: riscv: Restore event state on SBI STAR..."): 2
  potential issues (2 Medium)
- Patch 3 ("drivers/perf: riscv: Keep throttled events stopped a..."): 1
  potential issue (1 Low)
- Patch 4 ("drivers/perf: riscv: Track counters rearmed by overf..."): 1
  potential issue (1 Medium)
- Patch 5 ("drivers/perf: riscv: Resume counters on an empty ove..."): 2
  potential issues (2 Medium)
- Patch 6 ("drivers/perf: riscv: Restart only counters stopped f..."): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 2-6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231094534.8784=
-9-zhangzhanpeng.jasper@bytedance.com
