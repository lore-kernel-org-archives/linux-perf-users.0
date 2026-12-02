Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796233045;
	b=sn0FxQOZCnjTXb3e+XTwNlsAnv2uA9CU1gBU2XgEoHjgG3LDkVGucHYEyZvELl6RSQOw
	 Am9oiTg4jrg5QHUcXiERU8cLFGnPC0m2wXdr4de7L0P/IO5ozuoksG10f+hJcQPqH17jp
	 +DKdcUBkyZKebsurxgUMtOYw2VkUVEkoCYf+2cDWP1g88OUN2uvzfb/i1GOi5CxJgPOsD
	 FFgqL6rATfzfEPLC4OW0BXlX+IkwDJqhucgu32tetgJYUMqNJr+WHt8uAh8Pj3+Vwynyj
	 a4+cvFI3xPBSUWcibA+iPI9nzMCzmhh+AIGvx/wksyRoUjvMcNtBSiPYfiXc2nE4S6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233045;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=8f7xZV0o6ry+XN2BEeDLU3BdR+jgEbS0JQwlFflXfrY=;
	b=irGJlwM2T9e6nmXJBCFUdk3KhDeDuZqJqiGSwFeTUTIXqyWfoA7TjAEM6nF9DGDAIT7N
	 PxtacqeBMmy//d81Ohe0WWSI+5/HqrPKGIxP42BS2Z8TYny3F9nqeup7v6IaMpCBPsaE5
	 N1gGxoV3rTYrH05dSCoSD4kKLjh+S7dzfSW/XmciXYL8+1O1jQge7XroouoVqb20TEdDO
	 BNAa1oA5bZx8fOjzy8HdNLhax/Fm1T6C/5qjszRcvohBQPCw3gSnhmhQNuRUF21LRuFZ2
	 AUQyfLoYw4ZZawmfRu1Ns9lQdyxp9MxvgovyU/lcinRydnxF/6Qlmc3Zql3AswunXnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=maJL0tAT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B5B7606A337
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 17:37:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=maJL0tAT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF2AE1F000C1;
	Wed,  2 Dec 2026 17:37:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796233044;
	bh=8f7xZV0o6ry+XN2BEeDLU3BdR+jgEbS0JQwlFflXfrY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=maJL0tATyoCtCpNVZ6U68aH3s+BqZ6JfWaEvaEoJvqrqsLYYIrhAkLdkEun54Iwt3
	 76N+DEezcV0BWy/s8ozItuRRZougGa9cyEYKXoLGFuuLbdA3fSZUrH+prplLCA1xkN
	 9jPtDXFCY5DrbWvvrH9pnGkB2EbWAplYS0WnhbUM2BdvcdJSyN2JcwSvqVxLvJxLJO
	 cBUJNAuWhmvl/yOZA6oO+2pR/HP2ecNaowC0tHNSKwLAeGYOBMdJTnbQck/ZGi68R9
	 spwrcasv58zJhQJidKCEVhF2rhn8hImhGd4Dvj6fCTYZkb8HzfvdTW5tFtntJq9fTN
	 p1QkQhrHk+lYQ==
Message-ID: <sashiko-outbox-246345@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH V3 1/2] perf disasm powerpc: Don't use a string literal
 as the instruction name
Reply-To: sashiko-reviews@lists.linux.dev
To: "Athira Rajeev" <atrajeev@linux.ibm.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261202172048.99786-1-atrajeev@linux.ibm.com>
References: <20261202172048.99786-1-atrajeev@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 17:37:24 +0000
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
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202172048.9978=
6-1-atrajeev@linux.ibm.com
