Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796365051;
	b=DJlZQrKw6r+KFqFLAJB85cnc1zMG4CsRpmih8WSOMTtNmPXDZoEO5gueeybNniRwNjna
	 /1hqR0wUlmQFPVsy/g5hxCGVYLrUV+y1HnaG90LjOG7slEfiZvbFEAlPcYKOWuKFGn1dF
	 k4dhxiZo/IRmA5P8QtqxpyJMrFmSCr3vL1uPRvzVn4Ly8ANxaP8JEZPTEmbwX6nRKmNrq
	 4EJcwkGY2BGEN3zko8wx710VUAV7FUHi4t8/GY7HhlS6kjC6ue/fszQxfWSTj//91B0Cr
	 ej8z2ju8qmA9o94IypFexAfYpKePfHgyapg/8Dg+Nccv2ThlOOjsuwaZ29luHNnfOiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365051;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=QRtnYHXu/HUtmpoIob59As0VrLIj5qigttmMRqGgNtU=;
	b=IZLb/DTsEjMAhwqS8QsTkFTgGNwB1cBGM0Rsh6f5inIJWsO9JQo2BJS40/U4JxmvOEBF
	 2kWjC9vFcVs3FjYf9LL3TIxvefP92mzJH52ECdT+IeuYNPRDVllOSZQZZK9De0pDKIjeZ
	 tZ2o/rN5xEs2KykJm2QSvvtHOchUFoBJxv2lCL5wTpd2X8pRNIhJLm33T5x00uBCiyGCE
	 pakIl7BKYr7/9EqZ5JqhC9/BZ7htGLuSwaf7OqnxHF6mOrnwR41yPZuVnEiMzdMvIEvJL
	 On+Pgi9ZH37vK5Vgy1MrXK9Ukj3rbewzDOMXPHx2A9/XvM1bDWtRuMT12nv6JKt3iJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="IJ/7Kd3M";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDCFC606A322
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 06:17:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IJ/7Kd3M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AD6E1F0092C;
	Fri,  4 Dec 2026 06:17:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796365050;
	bh=QRtnYHXu/HUtmpoIob59As0VrLIj5qigttmMRqGgNtU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IJ/7Kd3Muu0bhYz3yqVKhDizIGS4SRtHIGellpYaypIhxCVllyx/mqB1dmhxCLOAC
	 LN/tpBbdD9bg8H39IR4i/WbAYqR2lUUTAOJroOHqvmKbIvH8O2K8iQGM7b105dWale
	 8Sd7oaD0loTWwyWN5OSzxx/q0Hnf761liyI1kKwlBy57qgSfwIDrr/SQe9gSdoWjd1
	 V7HtAWcyg8RRMTI1Ce8l/yK74iIZVo4bEW1dCHH59paFFZPKSOnxl9oLz4/rCPn3v1
	 T/6g3IrT/T+9v+VulgRG6BQg8jQ2079lkyIlTlDON1sZTSNMQupinym2VieoWP3FYy
	 DS1AIrMU1Aslw==
Message-ID: <sashiko-outbox-249202@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] uprobes: Fix UPROBE_COPY_INSN ordering and
 breakpoint removal
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWFzYW1pIEhpcmFtYXRzdSAoR29vZ2xlKQ==?= <mhiramat@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <179636410109.1272823.4239028800411906863.stgit@mhiramat.c.googlers.com>
References: <179636410109.1272823.4239028800411906863.stgit@mhiramat.c.googlers.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 06:17:30 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179636410109.127282=
3.4239028800411906863.stgit@mhiramat.c.googlers.com
