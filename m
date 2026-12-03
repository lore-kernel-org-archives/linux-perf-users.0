Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293036;
	b=uqAioJwEUttfsi2MwyUudePW3C3PXA8opF3R5X3iA2ENJDNaP9DVNpT/xU9JjnsVbcSd
	 ZNvzG0oKXG31LnX/HUO3G9I5EWk3fz2jzFsIbviqgWexO7bTpNuxc4+DaC/eEpbOak60c
	 /8JRa7wc5bSsZRAA6H2xrD3O/KGgDPAIOYW92lRUahFlBgBDF/1StKfXkjGFYutah9KOi
	 6GSFlJLWbWC9ykNCNB56W2k3lF3XzgOLaSywABnJZLBtfGiXlYZsU3w9R5Ajzv1tpNLbC
	 zxItwsjR+4Ijl7f9PNcwsy8xti9b7uoPAnFQTloZTd/i91Ccm6YtQ2+4zwqeaoRbSeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293036;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=fXVYgXWllaW2Astk2fhEpVF1FJfYOmtXL+u+W1U8OEs=;
	b=lp+7n1O3JDi6W+/kvbr3E05YgE+7QP++DbfCZO0HmuM3usxKt3FwVTQoMw43B8Q/thOZ
	 jPERobMyRPDtuQ4O92Ct3Ai9UXBYFkudzOq+mXTRXf+IlstAbUYstLjaApy0Eqc7Kt/0Z
	 RRLOuE1PlyK8HTOz+LGg3bvXRu0/FM2MPeWt4NC0+d+Fnl10omuLlXb8D3bVBPXtVjxJD
	 lWSIwcwkp5U109NlAxJYBY/AD0f8Zy14fiQGpjtGOFzpVyil1BoaHr1APFKB4grqR+yz7
	 6qx2GRDAw+a17W3LPMkPIsU3GrN8Q00bhm1jNrtj7Zxsjcia15JZQXXc/cMYHQGr/hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UhSM0FUS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8265606A32F
	for <linux-perf-users@vger.kernel.org>; Thu,  3 Dec 2026 10:17:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UhSM0FUS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83EEF1F00893;
	Thu,  3 Dec 2026 10:17:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796293036;
	bh=fXVYgXWllaW2Astk2fhEpVF1FJfYOmtXL+u+W1U8OEs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UhSM0FUS8Iz4TEtP9boanjTNlHsHiF+8TbDByEyH396q5BRS3mDdxhA7zTVtzvWTa
	 7etmTXpW7XSo7fL7jquio0YQJnTjVscX/fKrYnqj2fO7AsK7wh+Nntm/ZASR997sgX
	 gIiORPIeWMfvyAHLnS5weC69Z3vi08XR0jQQYwoIpnrMtCT7LH0ryCC1tKKm3ar9L/
	 ILSnVI7Zbv+pMxmVz9GSgnMlJx+XiirOjx9ysrEqqkNo3wt5DiFP3Ych5g7QzcbAvS
	 a4fYMAr0/M+Lt2DJr0Qg8Y1BJ8QGhbYnDCDbrWSsWCsTMXe+mbuRyoKZjCG5sHRvwo
	 neiyPG2AJTUbA==
Message-ID: <sashiko-outbox-247558@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] uprobes: Fix UPROBE_COPY_INSN ordering and
 breakpoint removal
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWFzYW1pIEhpcmFtYXRzdSAoR29vZ2xlKQ==?= <mhiramat@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <179629192497.2709886.2379669650835098449.stgit@mhiramat.c.googlers.com>
References: <179629192497.2709886.2379669650835098449.stgit@mhiramat.c.googlers.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 10:17:16 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("uprobes: Skip remove_breakpoint() if UPROBE_COPY_INS..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179629192497.270988=
6.2379669650835098449.stgit@mhiramat.c.googlers.com
