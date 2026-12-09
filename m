Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796790102;
	b=GAUPPQPm8sE3sbK7pWh3ID/Vn5SLRWCeQT40t75m9u0C8z745djoFFndfIAv+9bg8l/g
	 cPO9ulxQVZgSbFGVRPLUV9PIrAUPnN9kvJKrtrYM5hH8gFEC5jvf3L7Jm1BVJPWWOSLAb
	 GIvgzxSHq2d+9sw2MUHKk2juIksP5dRJ1sIHj6N96IoNO5GKivjImhj4N2kziH1FXqI6C
	 IbqSGBaUvWsVcuK40ilY01fFD/38VxavEpoKcEjx/Ux677sa0kYPwGkWrFrgo1loiVrta
	 V1aVMXT1ulOjv4ZaLN2LgYjMjWv0w35apwgiLai30NLPKLDX+V+k70gZ3a7y0EQat1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796790102;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FhL3T7DZwKZqk1xEfRo8HaJkXESuj3Ix2WG8/cVXF2A=;
	b=mJ0e3HADDqLXhtdya5XDNmFGC4WAssgTgRtfNAIf7mxxycatMB/uML78TLPo1P3LHNZI
	 gn1IbNr5tu/Q/yrwivS+bIWiMR8WTLNlprxoe1R1RAqbMAe3M5NynrWWvlQ0XDH2JPq1O
	 0q4DPoQKS7f2IAcGSXPL2KAq4hjPax++cXMo846RKog8DF5x7L2FJgdiecqwU1EkywM05
	 CXkHmFpRKgegvRcdyRl9ys2PAFa02qqn+fIn7tYYo6vvAhClzG52Z7LJn55+kxP/hZJw8
	 2m1DnQUDGAzk6SJxM6jmiWGmVc+p+O/CaEVk138lBQou/VjEqZ1RmT5bjbZ49MthvsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XF0/kTGf";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F828606A31D
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 04:21:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XF0/kTGf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 474B81F0092B;
	Wed,  9 Dec 2026 04:21:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796790101;
	bh=FhL3T7DZwKZqk1xEfRo8HaJkXESuj3Ix2WG8/cVXF2A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XF0/kTGfBzKwNmcipOFFxmPc2p8GJOWD1JErmyVVNmJjWetfy8m1gczIivn26EWcA
	 EutrlFLCLJh8ScpcoXTS297/thX/eN9wWi1b2ME9w8oNVR0nBB0CCLF2WgGYZ/dUk6
	 BZFgDGOclCMBarouChnyNlhM82OGQeuE9z5QDQc/OCuCuOfttvRb7LQvtNp+1b9lFf
	 lzze9o+FX6eoXNh0S1+VUIHOHw9nIROLCnC984NFf9pWd6bwA85zVUYvtiJqUs30hR
	 V0hJyhqb+XmCbz/tM2Y4m4QWSYHQUZ6RrdYn8/MI8yDl5FEqzLMtTmcT5k/UnWtO3n
	 LNBl7AIlLRaKA==
Message-ID: <sashiko-outbox-258036@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 00/16] perf: Per-env PMUs, cross-arch CPUID matching,
 and perf_pmu_event cleanup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261209035943.18788-1-irogers@google.com>
References: <20261208215047.2349040-1-irogers@google.com>
 <20261209035943.18788-1-irogers@google.com>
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
Date: Wed, 09 Dec 2026 04:21:40 +0000

Sashiko has finished reviewing this 16-patch series:

- Patches 2-7, 9-11, and 13-16: no issues found.
- Patch 1 ("perf pmus: Don't skip core PMUs as duplicates"): 1 potential
  issue (1 Low)
- Patch 8 ("perf metricgroup: Pass struct perf_pmus to metricgro..."): 1
  potential issue (1 Medium)
- Patch 12 ("perf header: Pass e_machine to strcmp_cpuid_str()"): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 1, 8, and
12.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209035943.1878=
8-1-irogers@google.com
