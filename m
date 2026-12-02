Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796197648;
	b=O0mJXepP0XKN61UejRJtQBeTAQ+YkJU8+ERvg096kODzPwpDLG7XjgtVemOkpDC/Tjhk
	 KSOMUfCUpuee3CTlRNNuYgmwdd52AhrXnjY1IBak5ZTTwULadBhAJL9INf67+IkTe3QmM
	 R5/ae2baxz7RNFPVCTkamnCRrosqsBmx/tqZFIn9XIDsN+sRWaGX5yKTy0wyAMcb1yR2h
	 ae/hg/tAIYjFIADoxkNCj4zjfPm/k8ln0FniJVfSgxdzr+9sgiKJgzjOPZBcZnyJa9gjZ
	 tHfLkF4zVf7t7mayNWt+ohpyA/9/ir5c+DO4rXfMMgXNnOAWYd9CArd38ml5sUDGlcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796197648;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=28TxuNXD33UcXWk3IkomWMLWqkZ6IijsUyuejVVKm2g=;
	b=1XC2Gg9AXSOax2MaBzO2ceNponxmwKV0mUrLYFOcE8pyq7jLz2MaPrCH8yh5Q7Etzr++
	 7MU9LbvkaXviY/5rJU+bxVg1Z0DLV7dZf8RQZolSuyqBe5EEzgsm7V3QijpbzKHU9kueU
	 XOX2BwAvnwofAFzznF7zigqVvqfM04rSolTPyZMv7FKEso/s8U2f+HeqiCh0K+O3LvUwZ
	 TngJ+h3kDmWhlgxXAtKUpupQQZfeBvNi2nxqYxeLpKBV729ByUtiT0AbhgsQzuPL/LDQE
	 YpTtDUPxcArCixxsYeQVO++kxpi7Ou5u8ESE702MBe3w9oN0co+k27RTYqE3Oul7pSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EU9VaHpG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1FDF606A31A
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 07:47:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EU9VaHpG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA3F71F000C1;
	Wed,  2 Dec 2026 07:47:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796197648;
	bh=28TxuNXD33UcXWk3IkomWMLWqkZ6IijsUyuejVVKm2g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EU9VaHpGdCXHO1kxcxo47qmva1NM4tDyW8JvHoRjW1JrOxjeXd1nZkXrqIGbMLi4S
	 eJcyM66PE5HIdnaAmxkmSAdkQ5XirAUXUOde55fA5t1H9m/bzqF2UqEan92vkWtbCa
	 jx0+tY8IVFfZSRU4UZmGnDYQ2QF1+1tXo1lSrlXYwR9UOLOrvrbh2oPuPEP/OdLjLZ
	 q2gJRBE71IVNE2OL5aghxTZPKblrW6kuDnCa9JfSdhE+NJGnhHw11Q7pnBcvPC88WM
	 xHD8KV8VmIqMJgQiO70f7P2FA+sLXv7JBFNLl18O83CcWN0GsJ4Cy5uNZhV3zLjZs5
	 ZbsgEPObxQ1iw==
Message-ID: <sashiko-outbox-245093@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 00/10] riscv: add SBI Supervisor Software Events
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhanpeng Zhang" <zhangzhanpeng.jasper@bytedance.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261202070003.42491-12-zhangzhanpeng.jasper@bytedance.com>
References: <20261202070003.42491-12-zhangzhanpeng.jasper@bytedance.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 07:47:25 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 10-patch series:

- Patches 1 and 5: no issues found.
- Patch 2 ("riscv: add support for SBI Supervisor Software Event..."): 1
  potential issue (1 High)
- Patch 3 ("riscv: sse: mask events during shutdown and kexec"): 1
  potential issue (1 Medium)
- Patch 4 ("drivers: firmware: add riscv SSE support"): 8 potential
  issues (4 High, 4 Medium)
- Patch 6 ("perf: RISC-V: support callchains with SSE delivery"): 5
  potential issues (2 High, 3 Medium)
- Patch 7 ("perf: RISC-V: add support for SSE event"): 10 potential
  issues (2 High, 7 Medium, 1 Low)
- Patch 9 ("selftests/riscv: add SSE test module"): 9 potential issues
  (5 Medium, 4 Low)
- Patch 10 ("selftests/riscv: add perf user-stack SSE copy regres..."):
  5 potential issues (3 Medium, 2 Low)
- Patch 8: skipped (not reviewed).

Detailed reviews have been sent as separate replies to patches 2-4, 6,
7, 9, and 10.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202070003.4249=
1-12-zhangzhanpeng.jasper@bytedance.com
