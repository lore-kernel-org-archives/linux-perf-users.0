Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315672;
	b=ezg/2WMDj/Uc72qxfzQayO6fB/vXU2akbOX/oK3NlBEmLqu/vM8fj99RNArGqQFR4lK/
	 N/MnMQZFB2paSEdyME4TmxPkJMIxQsKH5D/Q0NvKKNO8ZrPCa+qUOxZU/gaLOQGNM+Dpt
	 Aho/Tige2QO7cXF/8gJp7TwTSV7+eLkbabvxz9FkScufoTZRYnk+qVlZmrDUwTMQQZFNz
	 //xZ8A3IAWu6RFSXCswVgZLkaj9NSHktXv8VCOviA9Y2T61QhbeAU1r59/uEQLcdywxYu
	 05Hpa8kp6GmpMiE7hM0rHPgDXqgpbDngiGw74GMh4bBRs99d4VbzvWAnuLll/SJ69CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315672;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hwegG4+C+Eu02obyrfJ2JFo1Sn74qlAJ/lsZxBc+eec=;
	b=r0Xq01wKyd7N4RYZRdHwGVS/Oiv6oNcgt65YA5hMG/Yf1J3vFeBcio6GbRaLlRP/jl7R
	 2t8twqUDuLQlJz9m1ZJuIhaGzhxHf8JJVrm/8KvqCUuLoNsn5g42Ga0qvmcLtW76ovkzY
	 lv8t1QYcABpB7BVN5Xs242nTEvB5ETP344rp+lPCTuz3Duf8TCMVt7o4Cwbmiib7392sC
	 +gc5Ycpgv8NNdbaVXKGl+Cx8rtx3M+HC59WPKfbedztMNANuVAX1KxTKSt9/OX2mw+pgY
	 LjVAILd576lALWMxBN+B6hcmOMnvG18z9lj8rMg9FCAB4g9IXKJrcYpbEkZ4UWK/Y4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ndriOQYN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AEFC606A31D
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 06:21:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ndriOQYN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4C631F00936;
	Tue, 15 Dec 2026 06:21:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797315671;
	bh=hwegG4+C+Eu02obyrfJ2JFo1Sn74qlAJ/lsZxBc+eec=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ndriOQYNEEhDBESfloo6P3p/zv4gxJfyEYRZltkS7muXlCx0J+4D4aca0tqtDd3K1
	 E4EhXo+ZyKqCDY8SBYwG0kBhYX0V9vQkrUZAAUhbXJ3vGsaWruSaDDVXaW2vJ1TVZJ
	 3G2gPMoaeyn1ZsuOZ18AtIeKPgC8Bnr2n3Y/WwoxZlPZdBBFM/kWEGbrOZ//7b8ajr
	 zY1G6YbBibChdjzXrhjIpFZC2bG0qNhCBcRkHP05wVvyIITEVI7v1opsFQ6eX+8Om+
	 iu/oMwjyCLYTVte8uyJUe4Gb0UPd3bTqapomdvWik97LO7+EIorc8S4Wh1bFThWlgq
	 Ha+X6fMFsMa4Q==
Message-ID: <sashiko-outbox-270044@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 04/10] perf vendor events intel: Update clearwaterforest
 events from 1.04 to 1.05
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <497f84a400cb70dae3f29223377a1909400081d8.1797314884.git.irogers@google.com>
References: <cover.1797314884.git.irogers@google.com>
 <497f84a400cb70dae3f29223377a1909400081d8.1797314884.git.irogers@google.com>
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
Date: Tue, 15 Dec 2026 06:21:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf vendor events: commit message omits
  MEM_BOUND_STALLS_LOAD.ALL
--

commit 48d093ec4ac00bb2418fc5c119bf24e5dcb7379c
Author: Ian Rogers <irogers@google.com>

perf vendor events intel: Update clearwaterforest events from 1.04 to 1.05

This commit updates the clearwaterforest vendor PMU event definitions
from version 1.04 to 1.05, adding new stall and branch events and
updating existing stall descriptions.

> - Add MEM_BOUND_STALLS_IFETCH.*, MEM_BOUND_STALLS_LOAD.{L2_MISS,LLC_MISS},
>   and BR_INST_RETIRED.{FAR_BRANCH,TAKEN} events.

[Severity: Low]
Should this list MEM_BOUND_STALLS_LOAD.{ALL,L2_MISS,LLC_MISS}?  The patch
also adds MEM_BOUND_STALLS_LOAD.ALL to clearwaterforest/cache.json.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797314884.gi=
t.irogers@google.com?part=3D4
