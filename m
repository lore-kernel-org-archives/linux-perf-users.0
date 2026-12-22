Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972649;
	b=d5BXaGat0vY//jKvDhsGzCBomfY+DGOj5gWiRsRulOAP9gebxV9icC801KVeX3CyvH5G
	 AvVmuYcsXNqgU/LnrW157Tsp0r/2O1KeORu5LK8qkUtEgs0WaNaeYnaJGhB5os0prj+wm
	 IJNGAGCGfKNL6qmx1RCM6KZamJutmktQ5Bb7wf+XRs4b2JNjhTYloJ+V5YSr7GvOYwxNX
	 sjtXF73848YxRFM5HwHqAfjn/IIZ8jrjLlb4DnPgX57gH/iSfve4sgvoH0mv4bmeZs8V3
	 fSrEuov0BgMvW3zkN7fj6PA3hVsLcu38bXMqlt6jIVpZ9So0MRDx0yJ3B9Ijz2ArFaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972649;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=udvDM0RrWwwuiaozLJz+nqQ0m/d7k10mXmW6meYJJYM=;
	b=R/cbWFeUVsG3FhyPXnVBLT9zfVswiBBMfjUr1/nzWetzw9V73AzvJ6SvjvNWmW6zKXYH
	 Xa/NPp0CwVlX8XXLJAef//r1H+e5+k725SUXxOpMplze8jwV6dcxZOdjJYZZThbKjYTUi
	 IEfZkqLfnN6HEqHVv5otHIDMRII33VLfG4bWjEjt44jeeOwnfVQtwHlLQCwb9eLMOOnEX
	 Chv3gf7XNQkWt/blREfKYFdSiH+RKoJOu6hYlW56LDLUt+EEQVITkT4jD+oU1twnMpHen
	 dks5WPLeRAQA6WXb1Hzgnr7zrgk9hMAXH3L3xlM96tzxHbj2k50ZA4FVW3YCfCnBoiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kGo4Nem2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EB7A606A334
	for <linux-perf-users@vger.kernel.org>; Tue, 22 Dec 2026 20:50:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kGo4Nem2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5DDD1F000D9;
	Tue, 22 Dec 2026 20:50:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797972649;
	bh=udvDM0RrWwwuiaozLJz+nqQ0m/d7k10mXmW6meYJJYM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kGo4Nem2IkI+gxtIvkxMSN/9LE6YY/415rOAcI2P328UbvUm4fdfyWy1rxSL/GKM+
	 ckilczYVQB8XUNCDQTxN7ERUREtkAxi8LbJQBZPlwQUORlkLHTjDSLlk2dt5Ntbv+V
	 dJzVOjWux9s7qe1iml8MWvLsb/nDiqmFDE/7TV/2qrKrTrCdDYElvvqhet1MrOHqvG
	 rgLRaQZbLrTGOKm3K2vEE1jialDcTLu5IYULCsxP88L4ftHsKpkC94hQt8dVJM/qpX
	 c8VwekHyw/YI2hN65nbEObzDLZp/icZWbN+h69essVvhBMO+P4reqi+ahGW/OsXrE3
	 BQpybxU0BoXFg==
Message-ID: <sashiko-outbox-284972@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v5 0/4] Fix duplicate caller frame in arm64
 stack traces
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrii Nakryiko" <andrii@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261222204206.847953-1-andrii@kernel.org>
References: <20261222204206.847953-1-andrii@kernel.org>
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
Date: Tue, 22 Dec 2026 20:50:48 +0000

Sashiko has reviewed this 4-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222204206.8479=
53-1-andrii@kernel.org
