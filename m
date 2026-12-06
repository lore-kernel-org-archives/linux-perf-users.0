Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796525419;
	b=GtAuqWsMEXhDp9LQoOXHSHUML3Km3V9jO1PYJaJXXVZ7BnyRpNmGkvIjzhZd8EpoOEkn
	 2jKmL5M0gvitJjh1T16RItQXKldKliE5BJXnQjrGDOz+cO/nIJQg8aLtIs/KoTvpdqCnM
	 9bxOFAGTNnt7/vpc9doRHDhUsMczZoE+ZRqL9Xf6IjQ+OLlA404mkiC+SbZLDAt6G3X+g
	 DnOzOemZAfrUGnqDguWxXZTmLTEI5ehpHhcOd7BfLOGzWfgGusC84Xfo3b/aTui2Dz+8c
	 Zb9CKIMF26mttlGNFLBBc+0gwlEhpz3d+vr9lv/s/bxE3X68c+7WE77sVs9ZlGQEKIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796525419;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=NbwRSedh2Xk1E2mdcRyufJ9oMO7/b/MAuGy7nVUT880=;
	b=uFzYl0C8Rd4LHjz+FOkrP36r+t41g9UCK6CWIx83LoQZlpQiR0At9YcHAMc+GKMG0v5k
	 rTdAzJbRcVb9ajV6de63WtA8ax++gvEdS0nD7pwecMXCQJRupIAvO17+nYruodIYiJ2zv
	 0MKG+9WMhw1NML3zNNY0g/w/shQYoD6enZe1Cls1+/7xoYS4h4Oji59wGv11bRX7e853r
	 ZPbyEo7S5B9BeRK9xhKG9W/C+UxP++jnhNbjwyC5BJ/bqaQSy6ehJ8Bmc0nkfwCB66vGD
	 16E0chRaymix+8PiJzcPiBjE5AF9FcN1LeAt5xKWkuC3PrIcWh5S0Q7bCelGod2Pk0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xg3fn37K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 364EE606A335
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 02:50:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xg3fn37K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEDF41F0092B;
	Sun,  6 Dec 2026 02:50:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796525418;
	bh=NbwRSedh2Xk1E2mdcRyufJ9oMO7/b/MAuGy7nVUT880=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Xg3fn37KQ8IQd6F5lWwSfM884f+kZy1eWeW0J/udKEcAv5hiNd0CpqOb96VzQLz0A
	 I1hJJzAU27YD8VBLwWKKPYepRT8lEYibG/8ZD57o9vITESv75T57YPMRzM33hoKvSW
	 Mg28PBxZtCYvgJT5bPK5pVDRKfSAFRkZbMLCejdSkEb3/Qe+P6Kra9gXNTEcCmWASO
	 Al2mcLHOZyRhgQTrROgNZOnq9fm8t1EXjk67KWyCQ8LjG4OPfxYzqCORJd28cEUc7y
	 4gCHcs96mQgmjiAjfa/r6E2GGxnQ/cAQs1ya3cxkCS2vSsBJlG5jzuoexf+3IxnO1/
	 gl/H5m73lv1Lg==
Message-ID: <sashiko-outbox-252090@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/7] perf synthetic-events: Use PROCMAP_QUERY for
 mmap synthesis
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261206023413.3078292-1-irogers@google.com>
References: <20261206023413.3078292-1-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 02:50:18 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 7-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206023413.3078=
292-1-irogers@google.com
