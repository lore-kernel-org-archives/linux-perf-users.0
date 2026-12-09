Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837936;
	b=4+0OiJbaXRhDnZxPGwftXG3Pzdww3ogJMEaSukyP87WnJQVFhxLSDMGNX7GG2iIhrcWJ
	 bSglVtIZXryd2QzfOTer4fYkWEJub5ereZVIackH9nGAdUeXlEdTZn7muSVXVZxHLt/t/
	 RYeb9cJkjWuSLY81MGt27638h52Pgfy8LJBbFsI7U/kD16usQiVjVCFvfb15JmUbX9Q4U
	 un8a1yA6P9ORjnjPbjLlWR3fBC9+b/yltWMgSoSMRhDKeo/KDCVh2gzMbtg5EYfYSNuOk
	 L7TH8Yai+d3QKh5sgzMwriOlvm3dg0ALNGj0K8yOk0ktgsv8oUMf8fRWr76pwiL4rlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837936;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=q/TkBGZ4kejDPgEKr00Meyz662Bz3f+SptzabYtzVMk=;
	b=Im46cedlGXGsVeQjvxDCWF20iV7UNE48gSTMFi8j+QRXzwv3WEIfT24aGy2lIaL4Zf9Z
	 4epcw2riC8unSxlmXsT+WWppsc8gLoYu42CitLsLxYG0hq7+zz4HhPIzIfpfxgyT3Oxc8
	 AXVdqi5U4Uh0arNOBGhKSNxnCo0qeSq7APmJZfERMsYc6fehugyDdJLJjHnrRZwjwj2iB
	 IYY0E0RsgpoYiCYM8plfQpjrH1BoWtGD/X7Jd8ueDPYW9ThHR+A2+2WvpkvmI44mhabsl
	 Ts6fCbrjBXAnkU225smTC2q6wmTqr0Lsaz6euRDBLmBsU+OAkkieeOZPFJTkiIzfItQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OmFQxipO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50F00606A31D
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 17:38:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OmFQxipO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C92661F0092B;
	Wed,  9 Dec 2026 17:38:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796837935;
	bh=q/TkBGZ4kejDPgEKr00Meyz662Bz3f+SptzabYtzVMk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=OmFQxipO3pJKYnkqhF6GuPtIsD2EidCoJ0vOq6CubxFcUJY/d+gOIgmBDribPMCmo
	 xBAgzcLHngyIdTxu70mt4mvKhpcjUR3oji68kxdjf3klTe8ueuvgnQEjIPDyxRjg4T
	 vKAJXpj6+Sp3FVWTpBvmxSyFJ8uMKUGO3XrpZfxTZJ9GmKp2XGkr7zWIWIz++IXo9q
	 eEGDPnN9RpSRbfPGaLJHY3vffTRP91WI9vHxLrp05GeIV8RtD7XTJY+6pStaRBPLK8
	 owfmdBMaYIeFX4lxbjcpDO9/74XsmCAYbqWiW3/TbrYvTVL75Czhr11IBkCBf0vNYf
	 zLmDsX3PE+paA==
Message-ID: <sashiko-outbox-259302@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 0/5] perf annotate-data: Cache the per-instruction
 data type resolution
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaldo Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261209171843.19834-1-acme@kernel.org>
References: <20261209171843.19834-1-acme@kernel.org>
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
Date: Wed, 09 Dec 2026 17:38:53 +0000

Sashiko has finished reviewing this 5-patch series:

- Patches 1-4: no issues found.
- Patch 5 ("perf annotate-data: Print the data type cache lookups"): 6
  potential issues (3 Medium, 3 Low)

A detailed review has been sent as a separate reply to patch 5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209171843.1983=
4-1-acme@kernel.org
