Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796078299;
	b=xlFVHuoa4RXXhuJ96dWtnzu2q5nsmI6IaFOIIi+4iYBbypYziT/R7cW7VOSr7e7B1JFF
	 rGPWxy2cIQNan/XEnHBqWP5rpswnHPoT3Xv4e2dCwdVYLuVXkzAF/jsKTppPhtG+Q8yQ1
	 TMIiCJdwSgCparMvSbhqhZilQ9XePp7LF6ghqthqwR0rS1cxtPHTM4CcSWmpWKwVXFveI
	 IpDZdYMrmItRXeYVFTD+l8vwohZxaan7YVNOvuMKlC2tYzN+cXamxBypZ3DUgDNlFrpUZ
	 FKmtJKl2QAPm7XOIZyXud4/YRwWuBAzWky1xvAM/IOqP3oN+kKAX82+2h/StrjAe2Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796078299;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=2Jo8aj5obBZaeWOlConqXS5FVOP2ovIrUetlNslladA=;
	b=FsNXQOn6hTCoa240KkLxCE7w21zanlAdMPBYF6/eUBpwxlcyrFsH4lsGAnvXlCBo/BPY
	 ktC+T9tBI5pYFv5qRJQQjVSf4/H1KoB+UeGsTXgFvcZ3daO8/HmDVkMKb3EyQ6PCAwc/1
	 QiHIu0eLYPP4XmZ8OHPUklbYU52PbbnontpVEidlVARnmSM0x43mpGVbCFL6C/yu4wyNg
	 mNqGK/9yUhqy3iu4y6rCdnEE6eHas6PnnBT2+/oGPOpbsFgdMQofOAOEQVgZqlRk12NsW
	 U+QU9KkvCg7I/av1DgsfwItkowlEG0tvQrKbeyOSEtOKjggw+C3OBf60h8DRUAakYoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bzEvRPA8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11B46606A327
	for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 22:38:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bzEvRPA8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BB6D1F0089B;
	Mon, 30 Nov 2026 22:38:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796078298;
	bh=2Jo8aj5obBZaeWOlConqXS5FVOP2ovIrUetlNslladA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bzEvRPA8zSPl6+T3Vp3+JMKSUQhM/Aa3FivxOvxtuNgNQhRmZUTjG/OBMH6Fj4zc5
	 k4NAYuH///hfZIJ3POtVkfbDkhBaoJaIrjFFhe3tVMF23ijYEjB54W6FKDIJ7g/Lk7
	 nq/K7wLO/G9+w4qq/d6MYmdSCtfmjFTmhE7EyKaMofqhhsG1O/Wf7zCDpf1QLfUqla
	 hQ6O1Dze3gRem0etcazVrouYa7ONkocD+ilQ4W5YJuPNdsas6hoD2YiN4AhJviP6p0
	 Ch9jMTTk7V/NqGNfospYCHqmW9uE+mxCJdtYO7H2+jcJskunqOcBHtvMgdiiTuYr+w
	 brsixh3gkVg1g==
Message-ID: <sashiko-outbox-242122@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 00/11] perf jevents: Block-indexed string compression
 and default JEVENTS_ARCH=all
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261130222008.4189072-1-irogers@google.com>
References: <20261130222008.4189072-1-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 22:38:17 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 11-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130222008.4189=
072-1-irogers@google.com
