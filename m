Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831478;
	b=vCVOIKZ5DA3xZY3HYpz780NkquzCChwdF1/YlzuCE25NSz0MlSphlNp29f3BA+lC2bkl
	 lUIUHyCmukIeKJ+vIezx6k1G4U1IRkxUqbgLIGMkKCeuCS2omFflo9D8acB0kEU474n3r
	 YCQpnJJuYvTow0TlWV1aNHomNULEy9mDciYg2d4n9FCes55wFd1Uko1/UFSkunc2WJv1g
	 9XdLHnQ08Eu4cAlwPVvnrdh39qwSXn4PZ1djHe90okENYLuG2g5HGt8Gp9w5PrUPUnHun
	 uBoBPGLWRsbkA3ymitlBeNHU2gRWoYTRItlq9aY1NIbYd0OvI9gFWLGgoIrMDwrwbxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831478;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Pt3ZCM4mbZcqtXMVeeVPtK7btpOZSlG/N2097Ou1HZI=;
	b=Mhh11TOgghfkFuUqsAd5u/iGkFHXY1vsPq7/96Ye/yiWhBiZujr2xyQ+s5bSIrjBzUI2
	 dZ5zly0Ivwmc1LLbwHoaqls1St0Zr8t8rdPE2rXVgfSabZV+kpITmBkNu8BPbnRQeb1Q9
	 6YBZN9XvI1NpHrdEOTCgUNza43FY1bVofChrtsYOsi14gWmwi8wnIrxJF8PnDFoNuNkWa
	 MNVlCXF6fphwg0YSU/O0J1fKb47QANmCtGuPrDLrqDNBf3DZ2LLPv71887Y7mFFbXUCmg
	 YzY45q3qOPLk8EJRziCAgWb88dtngr0xmZ+SaalRIFcEyltPY9wQTaRYV3StjsBh4dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KhNcVZRs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 574F8606A31A
	for <linux-perf-users@vger.kernel.org>; Mon, 21 Dec 2026 05:37:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KhNcVZRs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D57011F000D9;
	Mon, 21 Dec 2026 05:37:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797831477;
	bh=Pt3ZCM4mbZcqtXMVeeVPtK7btpOZSlG/N2097Ou1HZI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=KhNcVZRs5iYVdv9yrF7dtXT/j8cdkqdlFjE5ClZe9/20tvhTHfZbBWkkHVMFQEXiG
	 Ld8EnaBbowptRQJRITYAlnZHH/qV1EDfUps9N9L3yDF8/9PBgXOOF4/iaBa/Q5tudS
	 4JqCbnEf9CvyeYZhfkMQn73iLeCPz5U/pUDIDhZCeLYrW5DY8+hxC6wTTR9zPnX+vc
	 6JTlR4MC8ocS2NkzpWinIeYqQVpM96HBPRirn/02UcZkhCZfx3S9ZC4hw71+xEz629
	 Q4EdPj1a5re/jHgcthbYpCAIL/8rWREW41BV7696x/pQV2Xa0jNlBiXu3D0iP8ppdP
	 rZIlBMKhcQClQ==
Message-ID: <sashiko-outbox-280982@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] perf stat: Escape cgroup names in JSON output
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ng Tian Xun" <luckilystar08@gmail.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261221051756.8062-1-luckilystar08@gmail.com>
References: <20261218013445.94382-1-luckilystar08@gmail.com>
 <20261221051756.8062-1-luckilystar08@gmail.com>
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
Date: Mon, 21 Dec 2026 05:37:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf tests: missing explicit stdio.h and stdbool.h includes in
  stat.c
--

commit f3e7bcc8f4d16ea24017a095e6fbc884d96f7e6a
Author: Ng Tian Xun <tianxun.ng@bytedance.com>

perf stat: Escape cgroup names in JSON output

This commit shares the JSON string escaping helper from perf data convert
with perf stat so cgroup names are escaped in JSON output, and adds a unit
test for the formatter.

Link: https://lore.kernel.org/r/ayZJoOBEPuAhcMhN@google.com

> diff --git a/tools/perf/tests/stat.c b/tools/perf/tests/stat.c
> index d60983657bade..3b47db475a67e 100644
> --- a/tools/perf/tests/stat.c
> +++ b/tools/perf/tests/stat.c
> @@ -1,5 +1,8 @@
>  // SPDX-License-Identifier: GPL-2.0
>  #include <linux/compiler.h>
> +#include <linux/kernel.h>
> +#include <stdlib.h>
> +#include <string.h>
>  #include "event.h"
>  #include "tests.h"
>  #include "stat.h"

[Severity: Low]
Should this also explicitly include <stdio.h> and <stdbool.h>?

test__stat_cgroup_json() directly uses FILE, open_memstream(), fclose(),
and bool, which currently rely on transitive includes from local headers.
Perf is built against both glibc and musl, so explicitly including the
required headers avoids build breakage if internal headers change.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221051756.8062=
-1-luckilystar08@gmail.com?part=3D1
