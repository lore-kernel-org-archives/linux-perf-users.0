Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650695;
	b=q2Vu6eKj/OpyGO1bY/la1UG0HsdJ+nE3a4iiWK7Jy6kYYOXFHzR0uAOoGbpDkQnjjXf0
	 nyJrhJlw00aIHu21XzlN21nPYMavX83zclAgFPxQBLTvGNE4AwBmXwBjx01YUIxADJKvy
	 R/tKeMIsSBCNBontG4QynJdCjzSHfixGqbfRAiqdPA94MtDsiQIlvHQjsGE4VpOOtKtcs
	 N5g4WMtTLPLyPziRdGo5bToiqnpojHenllc887V4br23MfWqPo8lg9m6Rp875hDjVeS/T
	 hCikcL0EnZFi9I+1nxjcYXjzM0PUG7NrIjcAMOyZryAgCruBoXdQ2zFRLWhNQcVFzgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650695;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=K3mA/77oTAYhSg1/NAHKCA+169pYRJcoVoqHHLM/luE=;
	b=ls81eflmPWwFkymNmUnACinppRex/20NA5+biRQUjF2cIdSo4I+c+P9V5bUZsr66LT8M
	 rbHehtTsgTCZXlJd6zCqcaJjesJzzVx8EsQRKaChlvhVhkfxx/A1f+QBygYgiZ9zCR2hW
	 F6Y4jKNjW7UTOaCYqY4zmtMDONQ8jL6YocXs5c8Chn8RRLqbmWAKhlC2LqjpjnZAsLuam
	 FZeZikB9Ej/NFaXZbMLZOcpLOA8Mq6fehvyEEAwVB6ABRqu6EIle/BT0nupS7/W706IAR
	 rxGSuDnAybkOfbZLkjUuqq59RJsQtmP+61pHuXBurFZJYiD8uHy4GQ5x2M0qSWjQBeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JjSQd5Rt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C769606A692
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 13:38:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JjSQd5Rt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13D411F00A18;
	Mon,  7 Dec 2026 13:38:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650695;
	bh=K3mA/77oTAYhSg1/NAHKCA+169pYRJcoVoqHHLM/luE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JjSQd5RtCpkLVr56Exus9Kfa5BAdWY5MzlDyWqNunZaARC/sgwMgZROpqII9ZgGFa
	 1JDOk+b23lzSWeqIFM4VbmjbnHAl3DbY1PidHpiwU9D0u1jEV1YexAlFLNnFxTW6h8
	 w3ZhzJfdK6r7mdpBsL8A04jVgKrjD5z0Q2Z/oyvub4uF/LJ8fr8Gt5ESSIs+xoZ4Ba
	 R/w9AvCan3Ex+al+2KT3GGcl5EF5IrCj8TXk347gzfSdAumL2ugZghAVAVpdb8Ul64
	 B8J5eMxlyL1TwMBS/XMTtzBzzOzoYuA1OtyZklR19h5vcbaD/cvqLq7tyJEy9V9zhW
	 qV64tsoULEh6w==
Message-ID: <sashiko-outbox-254151@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/8] perf: Support thread maps larger than one record
Reply-To: sashiko-reviews@lists.linux.dev
To: "Leo Yan" <leo.yan@arm.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261207-perf_fix_large_threads-v3-0-7d7f40389d0d@arm.com>
References: <20261207-perf_fix_large_threads-v3-0-7d7f40389d0d@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 13:38:14 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 8-patch series:

- Patches 2, 3, and 5-8: no issues found.
- Patch 1 ("libperf: Check for overflow when allocating xyarrays"): 1
  potential issue (1 Low)
- Patch 4 ("perf stat: Release the initial evlist before opening..."): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 1 and 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-perf_fix_l=
arge_threads-v3-0-7d7f40389d0d@arm.com
