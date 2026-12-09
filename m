Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847218;
	b=ZA6z7Yh/+JlFsr1CV1xWddrEX8+9n/yhemQeU5cA3S7TiSU/isBwLIlIBrrPAV+z1Kpc
	 sMvD+klm+vK9E9zXepEmbDs2u1MDdYHh+fMDQisOFWvM5nS05tE5FwmDM5Qfcu6Cfsl4w
	 K63n4BOdaxOfYBel0Uu+uhuXO+5hTk7aeVsIDUsMRUrTM7PPvw9T8pcxSYLJt4D2SUwhD
	 UuCTPIJfLH+Ho858WiAbu/XPMTe81tD+N+xXI2jI8QN9r+2FsziyP/jXy7aCo6qfrCRKN
	 tsFTI0oPJD513WIyjpXsHGzPTJTVzovgl9oXTjmTVwbqYaumBAsqUuJzQ2yPhR3/AXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847218;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=O8sqBClbfpHoYunh24CnwSus5kxTeSgLi2pYsR2WMVI=;
	b=QXKLFG67mGUlMEYKtpVyFvKOi46npX717EqiLlN5NUgV+yQV6uG6PRzuZEWjJfEaGJG9
	 DMVDNcgALQJJK6ffY6b24t0Ixoa9LvCsdYNHgSLtjWIbD9O8t5PPibQ0k8diVzxoHXPAQ
	 StBnGe1CfxrRBGfqDJqCtt0ck5pw877Eb57aQZQm/YFNZGWF0jcfDQ7qdYgrQ9oWF+d2s
	 /2xMAG4+9o5vRa5kpWP/GjBxmBFJYybXp/VKzhZxA4u2+bIqF5/hFKRQ68zjwYIItjWKM
	 Z9YlvXH2kUPa1C1KBgQtytgibg2jI6XNyPe9stuAHHyeRZON7uIzerlM2JRHbH4+N9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nk3WTZeQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40981606A31A
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 20:13:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nk3WTZeQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C35E81F0092B;
	Wed,  9 Dec 2026 20:13:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796847217;
	bh=O8sqBClbfpHoYunh24CnwSus5kxTeSgLi2pYsR2WMVI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=nk3WTZeQ47ify7IMKkZJrCYN/WFCjYk5DwX0WoTIwqFY4xLHeqTifwX2gVFW0K2oM
	 OOBM9lvDkPRNJo0r6/lxAqcMgVic5fZkm3WAc/jc0ZFSnSewnPpvKYS0RYPq+vi4lM
	 KjDlNMh7EmrB2fXis5R+8UCMtfqFzEZygSqo4T1RL/xoVRvXiKmU1RwgxwjWtg5XBK
	 Jez5zG3GfhEZ2CENiFP2SZvgecS7f025v/Sm5CA7J/S6Sy70dZcFuVZYT5FsD1Ng7e
	 00TJiyREaf/YeTOfjBiX6CRr1X9YxPnykwsBn3T+VS4glkEJMFiVX9bm1y6BGDdevs
	 UOQwIyhH8AJPQ==
Message-ID: <sashiko-outbox-259594@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 0/5] perf annotate-data: Cache the per-instruction
 data type resolution
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaldo Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261209195805.31443-1-acme@kernel.org>
References: <20261209195805.31443-1-acme@kernel.org>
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
Date: Wed, 09 Dec 2026 20:13:37 +0000

Sashiko has finished reviewing this 5-patch series:

- Patches 1-4: no issues found.
- Patch 5 ("perf annotate-data: Print the data type cache lookups"): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209195805.3144=
3-1-acme@kernel.org
